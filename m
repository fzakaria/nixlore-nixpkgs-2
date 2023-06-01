From: "HariAmoor-professional" <professional@hariamoor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fixed typo
Date: Thu, 01 Jun 2023 19:19:47 +0000
Message-ID: <235441.patch.34c31a40bf0b@nixpkgs.nixlore.dev>
In-Reply-To: <235441@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441/commits/34c31a40bf0bde2903fcde7aa7bd6a01762bde3c
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 2b7d4b4c1210..bce66ce1e306 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -3,13 +3,11 @@
 stdenv.mkDerivation rec {
   pname = "citus";
   version = "11.3.0";
-  # version = "11.0.6";
 
   src = fetchFromGitHub {
     owner  = "citusdata";
     repo   = "citus";
     rev    = "v${version}";
-    # sha256 = "zBygZLaFUnAkDEgrdeGwnWl1y+gIK4JWmB7gW482xx8=";
     sha256 = "e+pkKFFFIATIoODRmOGFr0yFCYo2Q7mVJJ/zbtObJ30=";
   };
 
@@ -30,7 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Transparent, distributed sharding and replication for PostgreSQL";
-    homepage    = https://www.citusdata.com/;
+    homepage    = "https://www.citusdata.com/";
     maintainers = with maintainers; [ ];
     platforms   = platforms.linux;
     license     = licenses.agpl3;
