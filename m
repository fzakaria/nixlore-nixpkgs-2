From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/llvm/rocm/default.nix
Date: Wed, 23 Mar 2022 03:39:18 +0000
Message-ID: <165362.patch.d4dce8a07be1@nixpkgs.nixlore.dev>
In-Reply-To: <165362@nixpkgs.nixlore.dev>
References: <165362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165362/commits/d4dce8a07be13d29e59bdffcd71f5d33fab3234c
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/rocm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
index 8feac8478c5b..18fd44612f10 100644
--- a/pkgs/development/compilers/llvm/rocm/default.nix
+++ b/pkgs/development/compilers/llvm/rocm/default.nix
@@ -47,7 +47,7 @@ in rec {
 
   compiler-rt = callPackage ./compiler-rt {
     inherit version llvm;
-    src = "${src}";
+    inherit src;
     stdenv = overrideCC stdenv clangNoCompilerRt;
   };
 
