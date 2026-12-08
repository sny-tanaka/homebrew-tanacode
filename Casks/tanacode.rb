# version と sha256 は、tanacode のリリースの公開のあとに、tanacode の .github/workflows/homebrew.yml が書き換えます。手では直しません
cask "tanacode" do
  arch arm: "arm64", intel: "x64"

  version "3.3.0"
  sha256 arm:   "0cd95c24326d126f4466470b4cdbd6c74e8a77f94f4210057016f3ec6636e038",
         intel: "c4f916818835b1d419dc8aefb9643350399b657795fea58282cb55ecf57db42b"

  url "https://github.com/sny-tanaka/tanacode/releases/download/v#{version}/tanacode-#{version}-mac-#{arch}.zip"
  name "tanacode"
  desc "Claude Code と IDE をひとつにしたデスクトップアプリ"
  homepage "https://github.com/sny-tanaka/tanacode"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "tanacode.app"

  # tanacode.app だけから quarantine の印（ダウンロードしたアプリに付く実行前の確認の印）を外します。-s は、アプリの中のシンボリックリンク自身の印も外すため。
  # v3.3.0 から Apple の Developer ID で署名・公証しているので、印が残っていても起動はできます。ただ、印があると更新のたびに初回の起動で
  # 「インターネットからダウンロードされたアプリです。開いてもよろしいですか？」が出て、tanacode の自動更新の再起動もそこで止まるため、外します
  postflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{appdir}}/tanacode.app"]
  end

  zap trash: "~/Library/Application Support/tanacode"

  caveats <<~EOS
    更新（brew upgrade）の前に、tanacode をメニューの「ファイル → Claude Code も止めて終了」で終了してください。
    アプリの入れ替えで、動いている Claude Code が途中で切れないようにするためです。
  EOS
end
