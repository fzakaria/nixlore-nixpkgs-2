From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/drivers/xboxdrv/default.nix
Date: Sun, 06 Feb 2022 21:52:34 +0000
Message-ID: <158405.patch.d4a080055b49@nixpkgs.nixlore.dev>
In-Reply-To: <158405@nixpkgs.nixlore.dev>
References: <158405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158405/commits/d4a080055b49d21a968c9600cfba9fe07715eae5
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/xboxdrv/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/drivers/xboxdrv/default.nix b/pkgs/misc/drivers/xboxdrv/default.nix
index 5a9e37eb03fc..f81e81ecbea0 100644
--- a/pkgs/misc/drivers/xboxdrv/default.nix
+++ b/pkgs/misc/drivers/xboxdrv/default.nix
@@ -10,7 +10,6 @@
 , dbus-glib
 }:
 
-
 stdenv.mkDerivation rec {
   pname = "xboxdrv";
   version = "0.8.8";
