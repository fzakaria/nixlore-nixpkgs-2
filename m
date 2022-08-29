From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.emoji-selector: 20 -> 22
Date: Mon, 29 Aug 2022 17:32:54 +0000
Message-ID: <188833.patch.5be725bd6991@nixpkgs.nixlore.dev>
In-Reply-To: <188833@nixpkgs.nixlore.dev>
References: <188833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188833/commits/5be725bd6991fd48b3a60f6f09a68732af73613e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/maoschanz/emoji-selector-for-gnome/releases/tag/21
- https://github.com/maoschanz/emoji-selector-for-gnome/releases/tag/22

(cherry picked from commit b7ee5671c255ce32696cfac3c032d9f2be024d79)
---
 pkgs/desktops/gnome/extensions/emoji-selector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/emoji-selector/default.nix b/pkgs/desktops/gnome/extensions/emoji-selector/default.nix
index 9b24c1241e13..bb8931510876 100644
--- a/pkgs/desktops/gnome/extensions/emoji-selector/default.nix
+++ b/pkgs/desktops/gnome/extensions/emoji-selector/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-emoji-selector";
-  version = "20";
+  version = "22";
 
   src = fetchFromGitHub {
     owner = "maoschanz";
     repo = "emoji-selector-for-gnome";
     rev = version;
-    sha256 = "sha256-I5aEHDC5GaGkAoH+1l4eyhBmJ+lmyZZoDw2Fq2SSlmo=";
+    sha256 = "sha256-sD/xlNrs2ntI7KaPMopT5CnFyuXd9ZKuKPNQYgiho0U=";
   };
 
   passthru = {
