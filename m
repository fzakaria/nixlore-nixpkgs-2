From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmaxminddb.meta.maintainers: add ajs124
Date: Sat, 09 Jul 2022 07:09:07 +0000
Message-ID: <180818.patch.dc7cb428fdde@nixpkgs.nixlore.dev>
In-Reply-To: <180818@nixpkgs.nixlore.dev>
References: <180818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180818/commits/dc7cb428fdde68c68eb906ac47a97635fd982d7e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/180818#issuecomment-1179554613
---
 pkgs/development/libraries/libmaxminddb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmaxminddb/default.nix b/pkgs/development/libraries/libmaxminddb/default.nix
index b72e5cf97da6..852d26344efa 100644
--- a/pkgs/development/libraries/libmaxminddb/default.nix
+++ b/pkgs/development/libraries/libmaxminddb/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     description = "C library for working with MaxMind geolocation DB files";
     homepage = "https://github.com/maxmind/libmaxminddb";
     license = licenses.asl20;
-    maintainers = [ ];
+    maintainers = [ maintainers.ajs124 ];
     mainProgram = "mmdblookup";
     platforms = platforms.all;
   };
