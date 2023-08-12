From: "Saori Yuko" <saori.yuko@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] add mfcj1205w drvier fix some more ig stuff
Date: Sat, 12 Aug 2023 22:36:34 +0000
Message-ID: <248793.patch.2a69cbfba9e8@nixpkgs.nixlore.dev>
In-Reply-To: <248793@nixpkgs.nixlore.dev>
References: <248793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248793/commits/2a69cbfba9e85294e82918893f6e627462a5b7e6
X-GitHub-Login: saori-yuko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6919ad97436..95cca962c1d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40747,7 +40747,6 @@ with pkgs;
   mfcl2740dwcupswrapper = callPackage ../misc/cups/drivers/mfcl2740dwcupswrapper { };
   mfcl2740dwlpr = callPackage ../misc/cups/drivers/mfcl2740dwlpr { };
 
-  # This driver is only available as a 32 bit proprietary binary driver
   mfcj1205wlpr = (callPackage ../misc/cups/drivers/brother/mfcj1205w { }).driver;
   mfcj1205wcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcj1205w { }).cupswrapper;
 
