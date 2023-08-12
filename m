From: "Saori Yuko" <saori.yuko@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add mfcj1205w drvier fix some stuff
Date: Sat, 12 Aug 2023 22:36:33 +0000
Message-ID: <248793.patch.7ff94dbb6afd@nixpkgs.nixlore.dev>
In-Reply-To: <248793@nixpkgs.nixlore.dev>
References: <248793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248793/commits/7ff94dbb6afd4f6d51cd5953c5d28e7b33b959d1
X-GitHub-Login: saori-yuko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix b/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
index 524862171d92..8fe79ca6f8c6 100644
--- a/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
@@ -45,7 +45,7 @@ in rec {
 
     meta = {
       description = "Brother ${lib.strings.toUpper model} driver";
-      homepage = "http://www.brother.com/";
+      homepage = "https://www.brother.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.unfree;
       platforms = [ "x86_64-linux" ];
@@ -78,7 +78,7 @@ in rec {
 
     meta = {
       description = "Brother ${lib.strings.toUpper model} CUPS wrapper driver";
-      homepage = "http://www.brother.com/";
+      homepage = "https://www.brother.com/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.gpl2;
       platforms = [ "x86_64-linux" ];
