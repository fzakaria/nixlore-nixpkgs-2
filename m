From: "Matthew Piziak" <matthew.piziak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 16:13:39 +0000
Message-ID: <101948.patch.8eeaad9129e2@nixpkgs.nixlore.dev>
In-Reply-To: <101948@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948/commits/8eeaad9129e265d36c7879765865793e66eee9a0
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix hash

version 1.6.9 is not released, so use revision hash
---
 pkgs/development/libraries/tdlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
index 4bf49e297e33..06909c078609 100644
--- a/pkgs/development/libraries/tdlib/default.nix
+++ b/pkgs/development/libraries/tdlib/default.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub, gperf, openssl, readline, zlib, cmake, stdenv }:
 
 stdenv.mkDerivation rec {
-  version = "1.6.0";
+  version = "1.6.9";
   pname = "tdlib";
 
   src = fetchFromGitHub {
     owner = "tdlib";
     repo = "td";
-    rev = "v${version}";
-    sha256 = "0zlzpl6fgszg18kwycyyyrnkm255dvc6fkq0b0y32m5wvwwl36cv";
+    rev = "32f2338bd199dd06a1b4b5f1ad14f2d4f2868f01";
+    sha256 = "0wv03hlgzrsc04kcwnwz6dsmkdzvhb0i1wjs08gzivwxw06pkq4n";
   };
 
   buildInputs = [ gperf openssl readline zlib ];
