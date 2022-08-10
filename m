From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] spidermonkey_*: remove useless dependency
Date: Wed, 10 Aug 2022 14:49:36 +0000
Message-ID: <185928.patch.a91c1a3a75b3@nixpkgs.nixlore.dev>
In-Reply-To: <185928@nixpkgs.nixlore.dev>
References: <185928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185928/commits/a91c1a3a75b34a55516c1b60bccc6f9d63a767e9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index a469ecd14c88..a5a49e13d9ef 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -14,7 +14,6 @@
 , pkg-config
 , python3
 , python39
-, rust-cbindgen
 , rustc
 , which
 , zip
@@ -78,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     pkg-config
     # 78 requires python up to 3.9
     (if lib.versionOlder version "91" then python39 else python3)
-    rust-cbindgen
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
