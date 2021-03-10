From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcslib: 7.3.1 -> 7.4
Date: Wed, 10 Mar 2021 03:59:03 +0000
Message-ID: <115689.patch.418997787752@nixpkgs.nixlore.dev>
In-Reply-To: <115689@nixpkgs.nixlore.dev>
References: <115689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115689/commits/418997787752c96b8acf4c5ad18346cb6c7cda51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wcslib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wcslib/default.nix b/pkgs/development/libraries/wcslib/default.nix
index c12118a99de4..f2695bf9e6e0 100644
--- a/pkgs/development/libraries/wcslib/default.nix
+++ b/pkgs/development/libraries/wcslib/default.nix
@@ -1,14 +1,14 @@
 { fetchurl,  lib, stdenv, flex }:
 
 stdenv.mkDerivation rec {
-  version = "7.3.1";
+  version = "7.4";
   pname = "wcslib";
 
   buildInputs = [ flex ];
 
   src = fetchurl {
     url = "ftp://ftp.atnf.csiro.au/pub/software/wcslib/${pname}-${version}.tar.bz2";
-    sha256 ="0p0bp3jll9v2094a8908vk82m7j7qkjqzkngm1r9qj1v6l6j5z6c";
+    sha256 ="sha256-ohyWQTYFWtHWjKnT6XFDdKncP/L3ByYirwjMT1oMURw=";
   };
 
   prePatch = ''
