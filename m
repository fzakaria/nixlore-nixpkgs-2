From: "Joan Arnaldich" <jarnaldich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Replaced libspatialite -> libspatialite.dev in configureFlags so that it gets actually enabled
Date: Fri, 08 Oct 2021 07:48:13 +0000
Message-ID: <140950.patch.d2ef345f75b7@nixpkgs.nixlore.dev>
In-Reply-To: <140950@nixpkgs.nixlore.dev>
References: <140950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140950/commits/d2ef345f75b77eee17d4efc7722226a8f58f2823
X-GitHub-Login: jarnaldich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index d00b184cae43..62735dfa9b0c 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     "--with-mysql=${getDev libmysqlclient}/bin/mysql_config"
     "--with-geotiff=${libgeotiff}"
     "--with-sqlite3=${sqlite.dev}"
-    "--with-spatialite=${libspatialite}"
+    "--with-spatialite=${libspatialite.dev}"
     "--with-python" # optional
     "--with-proj=${proj.dev}" # optional
     "--with-geos=${geos}/bin/geos-config" # optional
