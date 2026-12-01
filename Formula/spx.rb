class Spx < Formula
  desc "Terminal browser for the spec store"
  homepage "https://github.com/sschlesier/spx"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sschlesier/spx/releases/download/v2.2.0/spx-macos-arm64"
      sha256 "6e692296b4371f925ada1294ccba9b93cf74c599f0ccff21f9aa19837c25506d"
    else
      url "https://github.com/sschlesier/spx/releases/download/v2.2.0/spx-macos-amd64"
      sha256 "7246bc63fae67d971501b2595bff8da3f2a02374640857e9fc03e11a9aca4c77"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sschlesier/spx/releases/download/v2.2.0/spx-linux-arm64"
      sha256 "b537a331ca7685d4b78003109833c4ba9b63b9b5c03804fa2153a752729b1755"
    else
      url "https://github.com/sschlesier/spx/releases/download/v2.2.0/spx-linux-amd64"
      sha256 "f48db4b51102c60debfde42f2c642b3be1b5cf7c42f070100090a6bf22100330"
    end
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "spx-macos-arm64" : "spx-macos-amd64"
    else
      Hardware::CPU.arm? ? "spx-linux-arm64" : "spx-linux-amd64"
    end

    bin.install binary_name => "spx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spx --version")
  end
end
