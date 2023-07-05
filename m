From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lomiri.lomiri-ui-toolkit: Drop qtwayland re-propagation
Date: Wed, 05 Jul 2023 16:50:26 +0000
Message-ID: <241717.patch.fab9e87bc8fb@nixpkgs.nixlore.dev>
In-Reply-To: <241717@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717/commits/fab9e87bc8fbfc696321cd9b56b11bb433300b8b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapQtAppsHook will already take care of that in applications.
---
 pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 85905956fe0d..342ca72e9084 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -21,7 +21,6 @@
 , qtquickcontrols2
 , qtsvg
 , qtsystems
-, qtwayland
 , suru-icon-theme
 , wrapQtAppsHook
 , xvfb-run
@@ -236,7 +235,6 @@ stdenv.mkDerivation (finalAttrs: {
     qtfeedback
     qtgraphicaleffects
     qtsvg
-    qtwayland
   ];
 
   nativeCheckInputs = [
