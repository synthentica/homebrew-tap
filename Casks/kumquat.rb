cask "kumquat" do
  version "0.1.2"
  sha256 "4cdc91c9e4775fea125ccede4c2a41192d79dc268003a28c99a48875955f7ee1"

  url "https://github.com/synthentica/kumquat/releases/download/v#{version}/Kumquat.zip"
  name "Kumquat"
  desc "Drag-and-drop file converter with a modifier-key radial menu"
  homepage "https://github.com/synthentica/kumquat"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Kumquat.app"

  uninstall quit: "com.synthentica.kumquat"

  zap trash: [
    "~/Library/Caches/com.synthentica.kumquat",
    "~/Library/HTTPStorages/com.synthentica.kumquat",
    "~/Library/Preferences/com.synthentica.kumquat.plist",
    "~/Library/Saved Application State/com.synthentica.kumquat.savedState",
    "~/Library/WebKit/com.synthentica.kumquat",
  ]
end
