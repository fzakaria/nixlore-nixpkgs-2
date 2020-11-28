From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlib: 3.3.0 -> 4.0.0
Date: Sat, 28 Nov 2020 18:40:29 +0000
Message-ID: <105273.patch.516be3b6c30d@nixpkgs.nixlore.dev>
In-Reply-To: <105273@nixpkgs.nixlore.dev>
References: <105273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105273/commits/516be3b6c30d1e7c058eb8ba730abd80420cb3b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/newlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index 193ec53d5add..8e37d8b8c449 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, buildPackages }:
 
-let version = "3.3.0";
+let version = "4.0.0";
 in stdenv.mkDerivation {
   pname = "newlib";
   inherit version;
   src = fetchurl {
     url = "ftp://sourceware.org/pub/newlib/newlib-${version}.tar.gz";
-    sha256 = "0ricyx792ig2cb2x31b653yb7w7f7mf2111dv5h96lfzmqz9xpaq";
+    sha256 = "0lhh5428f62p4w7gmq62xf0dgcxir1yh6axvvqb855yfg44v1zvi";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
