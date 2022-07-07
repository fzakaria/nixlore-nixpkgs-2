From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] klee: order by alphabet
Date: Thu, 07 Jul 2022 09:06:58 +0000
Message-ID: <180466.patch.fb33c829c63e@nixpkgs.nixlore.dev>
In-Reply-To: <180466@nixpkgs.nixlore.dev>
References: <180466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180466/commits/fb33c829c63efbd96b30f15e0207792576d5acdd
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/klee/klee-uclibc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
index 861065986e87..a794fe2eee8a 100644
--- a/pkgs/applications/science/logic/klee/klee-uclibc.nix
+++ b/pkgs/applications/science/logic/klee/klee-uclibc.nix
@@ -36,10 +36,10 @@ clang.stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     clang
+    curl
     llvmPackages_11.llvm
     python3
     which
-    curl
   ];
 
   # Some uClibc sources depend on Linux headers.
