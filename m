From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] spidermonkey without smoosh can skip rust-cbindgen
Date: Tue, 10 May 2022 19:45:54 +0000
Message-ID: <172376.patch.82b181b9c86b@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/82b181b9c86bafd39039e6a09daecce81f1d9c8e
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index 8bcf31f98526..dfa7e16575a1 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     perl
     pkg-config
     python3
-    rust-cbindgen
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
