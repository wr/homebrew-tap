cask "mojito" do
  version "1.12.0"
  sha256 "619b0f97bcf3c5c5aaa0abfef44da1750494cf06778926fe1c84181a6f2546a9"

  url "https://github.com/wr/mojito/releases/download/v#{version}/Mojito.dmg"
  name "Mojito"
  desc "Type :emoji:, ::symbol::, and :::gif::: shortcodes in any text field"
  homepage "https://mojito.wells.ee/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Mojito.app"

  uninstall quit: "ee.wells.Mojito"

  zap trash: [
    "~/Library/Caches/ee.wells.Mojito",
    "~/Library/HTTPStorages/ee.wells.Mojito",
    "~/Library/Preferences/ee.wells.Mojito.plist",
  ]
end
