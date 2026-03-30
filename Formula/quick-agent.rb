class QuickAgent < Formula
  desc "Right-click any folder in macOS Finder to open AI coding agents"
  homepage "https://github.com/uburuntu/quick-agent"
  url "https://github.com/uburuntu/quick-agent/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "aa34d66df2185e2b84336f3bbb9cb74a1782ae0722affc564251efe532de9cf4"
  license "MIT"

  def install
    bin.install "quick-agent"
  end

  def caveats
    <<~EOS
      Run `quick-agent install` to set up Finder Quick Actions.

      After installation, right-click any folder in Finder to
      open it in Claude Code, Codex, Gemini, Aider, or Cursor.
    EOS
  end

  test do
    assert_match "quick-agent v#{version}", shell_output("#{bin}/quick-agent --version")
  end
end
