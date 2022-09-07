From: "Matias Scharager" <matias.scharager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] url fixed
Date: Wed, 07 Sep 2022 20:22:34 +0000
Message-ID: <190186.patch.c538c9284b10@nixpkgs.nixlore.dev>
In-Reply-To: <190186@nixpkgs.nixlore.dev>
References: <190186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190186/commits/c538c9284b10a1049980b235a8ee79633fb67073
X-GitHub-Login: pi314mm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/smlnj/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 4072ff4e01fe..984aed9e6d1d 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, Libsystem }:
 let
   version = "110.99.3";
-  baseurl = "http://smlnj.cs.uchicago.edu/dist/working/${version}";
+  baseurl = "https://smlnj.org/dist/working/${version}";
 
   arch = if stdenv.is64bit
     then "64"
