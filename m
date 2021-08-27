From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gtkdatabox: adjusted license type
Date: Fri, 27 Aug 2021 13:02:35 +0000
Message-ID: <135906.patch.ee995cb4c8a0@nixpkgs.nixlore.dev>
In-Reply-To: <135906@nixpkgs.nixlore.dev>
References: <135906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135906/commits/ee995cb4c8a0ea02b3c65d6e785501ab7be2a36b
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtkdatabox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtkdatabox/default.nix b/pkgs/development/libraries/gtkdatabox/default.nix
index 547753e88fa6..0cc510ce7313 100644
--- a/pkgs/development/libraries/gtkdatabox/default.nix
+++ b/pkgs/development/libraries/gtkdatabox/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "GTK widget for displaying large amounts of numerical data";
     homepage = "https://gtkdatabox.sourceforge.io/";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl2Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ yl3dy ];
   };
