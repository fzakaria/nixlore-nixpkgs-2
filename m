From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis: drop unused xlibsWrapper inputs
Date: Wed, 14 Dec 2022 23:37:07 +0000
Message-ID: <206154.patch.1666dc68b7ed@nixpkgs.nixlore.dev>
In-Reply-To: <206154@nixpkgs.nixlore.dev>
References: <206154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206154/commits/1666dc68b7edc3d5a9e65feac54a95dacdbcea92
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated as no material change in `out` output with `diffoscope`.
---
 pkgs/applications/gis/qgis/unwrapped.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 047173f00f30..57913c3e17e6 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -7,7 +7,6 @@
 , bison
 , proj
 , geos
-, xlibsWrapper
 , sqlite
 , gsl
 , qwt
@@ -92,7 +91,6 @@ in mkDerivation rec {
     openssl
     proj
     geos
-    xlibsWrapper
     sqlite
     gsl
     qwt
