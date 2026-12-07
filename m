From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geant4: 11.4.3 -> 11.5.0
Date: Mon, 07 Dec 2026 02:13:42 +0000
Message-ID: <598557.patch.53ca17fdcfe8@nixpkgs.nixlore.dev>
In-Reply-To: <598557@nixpkgs.nixlore.dev>
References: <598557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598557/commits/53ca17fdcfe814c10ede4adfc48609341f4825e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geant4/datasets.nix | 8 ++++----
 pkgs/by-name/ge/geant4/package.nix  | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ge/geant4/datasets.nix b/pkgs/by-name/ge/geant4/datasets.nix
index 87e9a9d62c6a..3162b3e1c9ec 100644
--- a/pkgs/by-name/ge/geant4/datasets.nix
+++ b/pkgs/by-name/ge/geant4/datasets.nix
@@ -59,8 +59,8 @@ builtins.listToAttrs (
 
       {
         pname = "G4EMLOW";
-        version = "8.8";
-        sha256 = "sha256-tgz9YxdvXRYQfiols1sjUVUDLRc110lnDKUP7eEmJM8=";
+        version = "9.0";
+        sha256 = "sha256-QT+/7ipb++PKcOWUe9s8jcldyOkOtmNr6WWINjggwx8=";
         envvar = "LE";
       }
 
@@ -73,8 +73,8 @@ builtins.listToAttrs (
 
       {
         pname = "G4RadioactiveDecay";
-        version = "6.1.2";
-        sha256 = "sha256-pA1+Prxk01VVxKSdD/HglFzWBdhDVNBTEhKTkUyuoTo=";
+        version = "6.1.4";
+        sha256 = "sha256-3rH4YDE08L0A7Pomf0ObxE3WjTloKw7bHIYMy1X+sYc=";
         envvar = "RADIOACTIVE";
       }
 
diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index c725ef07ec1b..09fe935aa0d1 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -38,12 +38,12 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "11.4.3";
+  version = "11.5.0";
   pname = "geant4";
 
   src = fetchurl {
     url = "https://cern.ch/geant4-data/releases/geant4-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-8ZK9WApuOk9gYADoHD99cIlkTeKQakIjPZ8iO3S0qUQ=";
+    hash = "sha256-FMOKRo2nWJjQGYF7VuHqPP+vlUz0PlEDOMiDdFo01mM=";
   };
 
   # Fix broken paths in a .pc
