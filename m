From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kodi.packages: add some missing licenses
Date: Fri, 19 Mar 2021 00:29:38 +0000
Message-ID: <116806.patch.ac7c606dab62@nixpkgs.nixlore.dev>
In-Reply-To: <116806@nixpkgs.nixlore.dev>
References: <116806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116806/commits/ac7c606dab62f73c78b04671db2e873f6425facc
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi-packages/controllers/default.nix    | 1 +
 .../video/kodi-packages/inputstream-adaptive/default.nix         | 1 +
 pkgs/applications/video/kodi-packages/joystick/default.nix       | 1 +
 pkgs/applications/video/kodi-packages/pdfreader/default.nix      | 1 +
 pkgs/applications/video/kodi-packages/pvr-hdhomerun/default.nix  | 1 +
 pkgs/applications/video/kodi-packages/pvr-hts/default.nix        | 1 +
 pkgs/applications/video/kodi-packages/steam-launcher/default.nix | 1 +
 pkgs/applications/video/kodi-packages/svtplay/default.nix        | 1 +
 8 files changed, 8 insertions(+)

diff --git a/pkgs/applications/video/kodi-packages/controllers/default.nix b/pkgs/applications/video/kodi-packages/controllers/default.nix
index a31d7ea257e6..825ad5d53fc4 100644
--- a/pkgs/applications/video/kodi-packages/controllers/default.nix
+++ b/pkgs/applications/video/kodi-packages/controllers/default.nix
@@ -16,6 +16,7 @@ buildKodiAddon rec {
   meta = with lib; {
     description = "Add support for different gaming controllers.";
     platforms = platforms.all;
+    license = licenses.odbl;
     maintainers = teams.kodi.members;
   };
 }
diff --git a/pkgs/applications/video/kodi-packages/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi-packages/inputstream-adaptive/default.nix
index f0c00f072c3b..136efe8a2432 100644
--- a/pkgs/applications/video/kodi-packages/inputstream-adaptive/default.nix
+++ b/pkgs/applications/video/kodi-packages/inputstream-adaptive/default.nix
@@ -23,6 +23,7 @@ buildKodiBinaryAddon rec {
     homepage = "https://github.com/peak3d/inputstream.adaptive";
     description = "Kodi inputstream addon for several manifest types";
     platforms = platforms.all;
+    license = licenses.gpl2Only;
     maintainers = teams.kodi.members;
   };
 }
diff --git a/pkgs/applications/video/kodi-packages/joystick/default.nix b/pkgs/applications/video/kodi-packages/joystick/default.nix
index 9aca399a4d6f..7090811ecb0a 100644
--- a/pkgs/applications/video/kodi-packages/joystick/default.nix
+++ b/pkgs/applications/video/kodi-packages/joystick/default.nix
@@ -14,6 +14,7 @@ buildKodiBinaryAddon rec {
   meta = with lib; {
     description = "Binary addon for raw joystick input.";
     platforms = platforms.all;
+    license = licenses.gpl2Only;
     maintainers = teams.kodi.members;
   };
 
diff --git a/pkgs/applications/video/kodi-packages/pdfreader/default.nix b/pkgs/applications/video/kodi-packages/pdfreader/default.nix
index 754839f78083..8896a94c9c39 100644
--- a/pkgs/applications/video/kodi-packages/pdfreader/default.nix
+++ b/pkgs/applications/video/kodi-packages/pdfreader/default.nix
@@ -14,6 +14,7 @@ buildKodiAddon rec {
   meta = with lib; {
     homepage = "https://forum.kodi.tv/showthread.php?tid=187421";
     description = "A comic book reader";
+    license = licenses.gpl2Plus;
     maintainers = teams.kodi.members;
   };
 }
diff --git a/pkgs/applications/video/kodi-packages/pvr-hdhomerun/default.nix b/pkgs/applications/video/kodi-packages/pvr-hdhomerun/default.nix
index 9c9c8ff5c98a..53b30af145a8 100644
--- a/pkgs/applications/video/kodi-packages/pvr-hdhomerun/default.nix
+++ b/pkgs/applications/video/kodi-packages/pvr-hdhomerun/default.nix
@@ -15,6 +15,7 @@ buildKodiBinaryAddon rec {
     homepage = "https://github.com/kodi-pvr/pvr.hdhomerun";
     description = "Kodi's HDHomeRun PVR client addon";
     platforms = platforms.all;
+    license = licenses.gpl2Only;
     maintainers = teams.kodi.members;
   };
 
diff --git a/pkgs/applications/video/kodi-packages/pvr-hts/default.nix b/pkgs/applications/video/kodi-packages/pvr-hts/default.nix
index 932516ed03be..d557b97c918f 100644
--- a/pkgs/applications/video/kodi-packages/pvr-hts/default.nix
+++ b/pkgs/applications/video/kodi-packages/pvr-hts/default.nix
@@ -15,6 +15,7 @@ buildKodiBinaryAddon rec {
     homepage = "https://github.com/kodi-pvr/pvr.hts";
     description = "Kodi's Tvheadend HTSP client addon";
     platforms = platforms.all;
+    license = licenses.gpl2Only;
     maintainers = teams.kodi.members;
   };
 
diff --git a/pkgs/applications/video/kodi-packages/steam-launcher/default.nix b/pkgs/applications/video/kodi-packages/steam-launcher/default.nix
index 2eb5e5950dfc..c4a695b8f813 100644
--- a/pkgs/applications/video/kodi-packages/steam-launcher/default.nix
+++ b/pkgs/applications/video/kodi-packages/steam-launcher/default.nix
@@ -23,6 +23,7 @@ buildKodiAddon {
       restart/maximise. Running pre/post Steam scripts can be
       configured via the addon.
     '';
+    license = licenses.gpl2Only;
     maintainers = teams.kodi.members;
   };
 }
diff --git a/pkgs/applications/video/kodi-packages/svtplay/default.nix b/pkgs/applications/video/kodi-packages/svtplay/default.nix
index c18126a58932..db4fbb642c05 100644
--- a/pkgs/applications/video/kodi-packages/svtplay/default.nix
+++ b/pkgs/applications/video/kodi-packages/svtplay/default.nix
@@ -21,6 +21,7 @@ buildKodiAddon rec {
       is the preferred video format by the plugin.
     '';
     platforms = platforms.all;
+    license = licenses.gpl3Plus;
     maintainers = teams.kodi.members;
   };
 }
