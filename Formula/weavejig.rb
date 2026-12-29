# The weavejig formula of the weavefoundry/homebrew-tap tap. WeaveJig's release
# workflow fills in packaging/homebrew/weavejig.rb.in and pushes the result to
# the tap: edit that template, not the tap's copy.
class Weavejig < Formula
  desc "Fast, native linter and formatter for Java"
  homepage "https://github.com/weavefoundry/weavejig"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weavefoundry/weavejig/releases/download/v0.1.0/weavejig-aarch64-apple-darwin.tar.gz"
      sha256 "6e156160cb267e36ff6c90b068e5601ce840f0375972a59d35c752cb624c1560"
    end
    on_intel do
      url "https://github.com/weavefoundry/weavejig/releases/download/v0.1.0/weavejig-x86_64-apple-darwin.tar.gz"
      sha256 "e83a84b2b81e4380288a242b64f985494812d6c34d9d05070d0d5c2a0746e30d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weavefoundry/weavejig/releases/download/v0.1.0/weavejig-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5fae421fc92c7230bfa020cec87bae1761beb468dc505f1bba815cf001bf8861"
    end
    on_intel do
      url "https://github.com/weavefoundry/weavejig/releases/download/v0.1.0/weavejig-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5b2af78672db3ff2931189d74220fe63d5ec36d0ad8e35ef57f91419dbed8280"
    end
  end

  def install
    bin.install "weavejig"
    # The notices of the libraries in the binary go with it.
    doc.install "THIRD-PARTY-NOTICES.txt", "RUST-NOTICES.html"
    generate_completions_from_executable(bin/"weavejig", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/weavejig --version")
    (testpath/"A.java").write "class A{int x;}\n"
    system bin/"weavejig", "format", "A.java"
    assert_equal "class A {\n  int x;\n}\n", (testpath/"A.java").read
  end
end
