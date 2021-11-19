From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] isl: remove unused args
Date: Fri, 19 Nov 2021 22:47:26 +0000
Message-ID: <146693.patch.f974e988c223@nixpkgs.nixlore.dev>
In-Reply-To: <146693@nixpkgs.nixlore.dev>
References: <146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146693/commits/f974e988c2239ef45d452e1609dc2d42c46b210d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isl/0.11.1.nix | 2 +-
 pkgs/development/libraries/isl/0.14.1.nix | 3 +--
 pkgs/development/libraries/isl/0.17.1.nix | 2 +-
 pkgs/development/libraries/isl/0.20.0.nix | 3 +--
 pkgs/development/libraries/isl/0.24.0.nix | 3 +--
 5 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/isl/0.11.1.nix b/pkgs/development/libraries/isl/0.11.1.nix
index fb48d1b3bcd8..7df8dd6f934e 100644
--- a/pkgs/development/libraries/isl/0.11.1.nix
+++ b/pkgs/development/libraries/isl/0.11.1.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, stdenv, fetchurl, gmp }:
+{ callPackage }:
 
 callPackage ./generic.nix {
   version = "0.11.1";
diff --git a/pkgs/development/libraries/isl/0.14.1.nix b/pkgs/development/libraries/isl/0.14.1.nix
index ec40cd17271f..dc8f3d90a5cd 100644
--- a/pkgs/development/libraries/isl/0.14.1.nix
+++ b/pkgs/development/libraries/isl/0.14.1.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, stdenv, fetchurl, gmp }:
+{ callPackage }:
 
 callPackage ./generic.nix rec {
   version = "0.14.1";
@@ -9,4 +9,3 @@ callPackage ./generic.nix rec {
   sha256 = "0xa6xagah5rywkywn19rzvbvhfvkmylhcxr6z9z7bz29cpiwk0l8";
   homepage = "https://www.kotnet.org/~skimo/isl/";
 }
-
diff --git a/pkgs/development/libraries/isl/0.17.1.nix b/pkgs/development/libraries/isl/0.17.1.nix
index 372b85c2b303..09c8ac35f073 100644
--- a/pkgs/development/libraries/isl/0.17.1.nix
+++ b/pkgs/development/libraries/isl/0.17.1.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, stdenv, fetchurl, gmp }:
+{ callPackage }:
 
 callPackage ./generic.nix rec {
   version = "0.17.1";
diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
index 1efeb5d30425..2b1017a946e0 100644
--- a/pkgs/development/libraries/isl/0.20.0.nix
+++ b/pkgs/development/libraries/isl/0.20.0.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, stdenv, fetchurl, gmp }:
+{ callPackage }:
 
 callPackage ./generic.nix rec {
   version = "0.20";
@@ -13,4 +13,3 @@ callPackage ./generic.nix rec {
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
   ];
 }
-
diff --git a/pkgs/development/libraries/isl/0.24.0.nix b/pkgs/development/libraries/isl/0.24.0.nix
index a54788612aa5..3a9e293d1607 100644
--- a/pkgs/development/libraries/isl/0.24.0.nix
+++ b/pkgs/development/libraries/isl/0.24.0.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, stdenv, fetchurl, gmp }:
+{ callPackage }:
 
 callPackage ./generic.nix rec {
   version = "0.24";
@@ -13,4 +13,3 @@ callPackage ./generic.nix rec {
     "--with-gcc-arch=generic" # don't guess -march=/mtune=
   ];
 }
-
