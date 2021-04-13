From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsearpc: build python3Package
Date: Tue, 13 Apr 2021 21:18:23 +0000
Message-ID: <119366.patch.04d498e2e643@nixpkgs.nixlore.dev>
In-Reply-To: <119366@nixpkgs.nixlore.dev>
References: <119366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119366/commits/04d498e2e6435a6ba31a2ec8b829dbf17e6728aa
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsearpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsearpc/default.nix b/pkgs/development/libraries/libsearpc/default.nix
index 3d57800346a4..8e5e27730c0c 100644
--- a/pkgs/development/libraries/libsearpc/default.nix
+++ b/pkgs/development/libraries/libsearpc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, python2Packages
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, python3Packages
 , glib, jansson }:
 
 stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs =
-    [ autoreconfHook python2Packages.python python2Packages.simplejson ];
+    [ autoreconfHook python3Packages.python python3Packages.simplejson ];
   propagatedBuildInputs = [ glib jansson ];
 
   meta = with lib; {
