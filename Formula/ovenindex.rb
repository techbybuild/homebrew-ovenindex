class Ovenindex < Formula
  desc "Query Dutch oven prices, specifications, and parts from Ovenindex"
  homepage "https://ovenindex.nl/developers/cli"
  url "https://github.com/techbybuild/homebrew-ovenindex/releases/download/v1.0.0/ovenindex-cli-1.0.0.tgz"
  sha256 "b041dfbb7d1231caed15a52c6bf544036d11e3afb4d50611a40f1e41bf5ea6a1"

  depends_on "node"

  def install
    bin.install "ovenindex.mjs" => "ovenindex"
  end

  test do
    assert_match "ovenindex [--sandbox]", shell_output("#{bin}/ovenindex --help")
  end
end
