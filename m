From: "Krutonium" <PFCKrutonium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add Krutonium to Maintainers Fix Description to align with CONTRIBUTING.MD
Date: Tue, 09 May 2023 08:34:09 +0000
Message-ID: <230833.patch.1ca2dc6e580d@nixpkgs.nixlore.dev>
In-Reply-To: <230833@nixpkgs.nixlore.dev>
References: <230833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230833/commits/1ca2dc6e580d652c6111d9d92087ad13df148152
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 8 +++++++-
 .../applications/misc/steam-gyro-for-cemuhook/default.nix | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b5f18ccab74..c9b8ce911b06 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3161,7 +3161,7 @@
   considerate = {
     email = "viktor.kronvall@gmail.com";
     github = "considerate";
-    githubId = 217918;
+ame = "Your name";    githubId = 217918;
     name = "Viktor Kronvall";
   };
   contrun = {
@@ -8554,6 +8554,12 @@
     githubId = 5759930;
     name = "Alexis Destrez";
   };
+  krutonium = {
+    email = "PFCKrutonium@gmail.com";
+    github = "krutonium";
+    githubId = 3945538;
+    name = "Kenton Boadway";
+  };
   ktf = {
     email = "giulio.eulisse@cern.ch";
     github = "ktf";
diff --git a/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix b/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix
index ce56eaae626c..469ab34b12b1 100644
--- a/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix
+++ b/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix
@@ -26,7 +26,7 @@ appimageTools.wrapType2 {
   '';
 
   meta = with lib; {
-    description = "Steam Gyro for Cemuhook is an application that enables Gyro controls for various emulators with the Steam Controller";
+    description = "An application that enables Gyro controls for various emulators with the Steam Controller";
     homepage = "https://github.com/FrogTheFrog/steam-gyro-for-cemuhook";
     license = licenses.mit;
     maintainers = with maintainers; [ krutonium ];
