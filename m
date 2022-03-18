From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 9.14.0 -> 9.15.0
Date: Fri, 18 Mar 2022 23:14:08 +0000
Message-ID: <164793.patch.f265e4fdf1fc@nixpkgs.nixlore.dev>
In-Reply-To: <164793@nixpkgs.nixlore.dev>
References: <164793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164793/commits/f265e4fdf1fcc900f94e3be730f024bff5782147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index 2c0698b74a8a..e41875ab5a5e 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "postman";
-  version = "9.14.0";
+  version = "9.15.0";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "sha256-pA3gT4xoIWhajY03JzVgHK5KyTx1uH6gyasuLTdt6cM=";
+    sha256 = "sha256-di2y4Rry4UqFXAqFZZU1EylpSp0ojCkUg2DG3caz6UM=";
     name = "${pname}.tar.gz";
   };
 
