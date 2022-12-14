From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis-ltr: drop unused xlibsWrapper inputs
Date: Wed, 14 Dec 2022 23:38:14 +0000
Message-ID: <206155.patch.dce61952e202@nixpkgs.nixlore.dev>
In-Reply-To: <206155@nixpkgs.nixlore.dev>
References: <206155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206155/commits/dce61952e202b11d43bc5b27c00d0c1e6bf2969d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated as no material change in `out` output with `diffoscope`.
---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index e0023f84faab..c694d5da3dbb 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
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
