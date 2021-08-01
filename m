From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] gccNgPackages_11.libstdcxx: fix path
Date: Sun, 01 Aug 2021 18:21:14 +0000
Message-ID: <132343.patch.7ac987ce66fd@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/7ac987ce66fda23836e8fdf5e17ee20bfeb0f1c1
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc-ng/11/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
index 4093cb3474b6..d40d6f394b9d 100644
--- a/pkgs/development/compilers/gcc-ng/11/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/default.nix
@@ -82,7 +82,7 @@ let
 
     libgfortran = callPackage ./libgfortran { };
 
-    libstdcxx = callPackage ./libstdcxx { };
+    libstdcxx = callPackage ./libstdc++ { };
 
     # TODO add (gnu) libunwind here? can already be built separately aiui
 
