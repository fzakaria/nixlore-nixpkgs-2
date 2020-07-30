From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/development/compilers/llvm/11/clang/default.nix
Date: Thu, 30 Jul 2020 00:42:29 +0000
Message-ID: <94204.patch.610853106f22@nixpkgs.nixlore.dev>
In-Reply-To: <94204@nixpkgs.nixlore.dev>
References: <94204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94204/commits/610853106f225f7be91bf3a2cb8d02fb78b5e37c
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: conferno <conferno@camfex.cz>
---
 pkgs/development/compilers/llvm/11/clang/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
index 2c256139d789..90cf830ead88 100644
--- a/pkgs/development/compilers/llvm/11/clang/default.nix
+++ b/pkgs/development/compilers/llvm/11/clang/default.nix
@@ -38,7 +38,6 @@ let
     patches = [
       ./purity.patch
       # https://reviews.llvm.org/D51899
-      ./compiler-rt-baremetal.patch
     ];
 
     postPatch = ''
