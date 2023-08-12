From: "Saori Yuko" <saori.yuko@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] add mfcj1205w drvier fix some more ig this stuff
Date: Sat, 12 Aug 2023 22:36:35 +0000
Message-ID: <248793.patch.71e044060e70@nixpkgs.nixlore.dev>
In-Reply-To: <248793@nixpkgs.nixlore.dev>
References: <248793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248793/commits/71e044060e707627ffacbe8f3073ddad5f5a2ffa
X-GitHub-Login: saori-yuko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ++++++
 pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5b1c63beb1c6..2c1535024798 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14962,6 +14962,12 @@
     githubId = 1153271;
     name = "Sander van der Burg";
   };
+  saoriyuko = {
+    email = "saori.yuko@protonmail.ch";
+    github = "saori-yuko";
+    githubId = 102890314;
+    name = "Saori Yuko";
+  };
   sarcasticadmin = {
     email = "rob@sarcasticadmin.com";
     github = "sarcasticadmin";
diff --git a/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix b/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
index 8fe79ca6f8c6..bb5b9e710475 100644
--- a/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcj1205w/default.nix
@@ -49,7 +49,7 @@ in rec {
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.unfree;
       platforms = [ "x86_64-linux" ];
-      maintainers = [ lib.maintainers.saori-yuko ];
+      maintainers = [ lib.maintainers.saoriyuko ];
     };
   };
 
@@ -82,7 +82,7 @@ in rec {
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
       license = lib.licenses.gpl2;
       platforms = [ "x86_64-linux" ];
-      maintainers = [ lib.maintainers.saori-yuko ];
+      maintainers = [ lib.maintainers.saoriyuko ];
     };
   };
 }
