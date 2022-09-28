From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault-bin: 1.10.5 -> 1.10.6
Date: Wed, 28 Sep 2022 19:43:13 +0000
Message-ID: <193385.patch.1cde143c6fd1@nixpkgs.nixlore.dev>
In-Reply-To: <193385@nixpkgs.nixlore.dev>
References: <193385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193385/commits/1cde143c6fd18de7ea47c5702731d1f05275072e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/vault/vault-bin.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/vault/vault-bin.nix b/pkgs/tools/security/vault/vault-bin.nix
index 62c202548401..cab92b1bf0f5 100644
--- a/pkgs/tools/security/vault/vault-bin.nix
+++ b/pkgs/tools/security/vault/vault-bin.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "vault-bin";
-  version = "1.10.5";
+  version = "1.10.6";
 
   src =
     let
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       sha256 = selectSystem {
-        x86_64-linux = "sha256-/tOaKSXx+rnpp0HWjCqgdZtaZZJruyNmWohPdijl2wI=";
-        aarch64-linux = "sha256-nGjVhzhxIfrEkxCf0SQ6pojgM/ZR9ySmSNXsj+3ZA/o=";
-        i686-linux = "sha256-ec8w2Y4nNYD8ELJauZFd8k3gdTU3wxoxALaL6kjnhKY=";
-        x86_64-darwin = "sha256-ubEFX1MX767CTfjnAhU/0SV3n6Rz+YJSoVmXph6Iw0Q=";
-        aarch64-darwin = "sha256-dxK7nGWi+2TCc9EcY8HJ2bcEFHmYGzAXCJ0rAvSCMeo=";
+        x86_64-linux = "sha256-U7Onzvnw393OqmFH4paJ7V2cYR0bFN5ElQrbz3iTt4c=";
+        aarch64-linux = "sha256-CgAKjigKT1LSHbRGs4Ixe6VGMaQtAXrkg3m62BMlD7w=";
+        i686-linux = "sha256-aBDL4sLDTTDjYKC9Enbme4OCBeNtofokIXf4J8LRosM=";
+        x86_64-darwin = "sha256-bGYNk2jea76TBYTLMdEzWpblvxHDL0l8ibhqCwQ/jmY=";
+        aarch64-darwin = "sha256-anWyi7i9r+AbPnLp8Go5ynH9Abz3VJWZXtNfo1ZN9TM=";
       };
     in
     fetchzip {
