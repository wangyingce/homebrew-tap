# 由 scripts/formula.mjs 从 checksums.txt 生成，不要手改。
class Tronx < Formula
  desc "在终端里干活的编码代理：读写文件、跑命令、搜网页、改代码"
  homepage "https://github.com/wangyingce/tronx"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wangyingce/tronx/releases/download/v0.1.0/tronx-darwin-arm64-v0.1.0.tar.gz"
      sha256 "af46e6cda230896ea8bdcfed47c1b2a0678e0e9f06f1f14240c2c4c6dd7b29a5"
    end
    on_intel do
      url "https://github.com/wangyingce/tronx/releases/download/v0.1.0/tronx-darwin-x86_64-v0.1.0.tar.gz"
      sha256 "4af0234af9d3df7aeff34ba70e3b0676c26a851dbef0f1f5324402b6797679bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wangyingce/tronx/releases/download/v0.1.0/tronx-linux-x86_64-v0.1.0.tar.gz"
      sha256 "d9cf48d2a84f3cd47d15da96c6f20575f6e7ba8c96aa1b761260c0e2cbaaacf4"
    end
  end

  def install
    bin.install "tronx"
  end

  test do
    assert_match "tronx", shell_output("#{bin}/tronx --version")
  end
end
