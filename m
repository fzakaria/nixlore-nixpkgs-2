From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: 2.4.6 -> 2.4.7
Date: Sun, 27 Mar 2022 08:38:46 +0000
Message-ID: <165922.patch.c62b0ecd1513@nixpkgs.nixlore.dev>
In-Reply-To: <165922@nixpkgs.nixlore.dev>
References: <165922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165922/commits/c62b0ecd1513238848380b473583adbd694230be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/expat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
index ac54ced75b1b..d622f16035eb 100644
--- a/pkgs/development/libraries/expat/default.nix
+++ b/pkgs/development/libraries/expat/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchurl
-# for passthru.tests
+  # for passthru.tests
 , python3
 , perlPackages
 , haskellPackages
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "expat";
-  version = "2.4.6";
+  version = "2.4.7";
 
   src = fetchurl {
     url = "https://github.com/libexpat/libexpat/releases/download/R_${lib.replaceStrings ["."] ["_"] version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-3lV5S3qbwhSFL9wHW+quzYVO/hNhWX5iaO6HlGlRKJs=";
+    sha256 = "sha256-mHViEIUwBZHx5kwY/T2joO7KSnT4hLmrrCdYrRvQen0=";
   };
 
   outputs = [ "out" "dev" ]; # TODO: fix referrers
