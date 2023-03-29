From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xfce.xfce4-screensaver: 4.18.0 -> 4.18.1
Date: Wed, 29 Mar 2023 02:34:01 +0000
Message-ID: <223671.patch.fed88087449e@nixpkgs.nixlore.dev>
In-Reply-To: <223671@nixpkgs.nixlore.dev>
References: <223671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223671/commits/fed88087449ef8c2b9e2774c49c71fbb2c01944c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-screensaver/-/compare/xfce4-screensaver-4.18.0...xfce4-screensaver-4.18.1
---
 pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
index 2fa9766f8d52..e7873eaa0b85 100644
--- a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
@@ -19,9 +19,9 @@
 mkXfceDerivation {
   category = "apps";
   pname = "xfce4-screensaver";
-  version = "4.18.0";
+  version = "4.18.1";
 
-  sha256 = "sha256-W9rEssR6jHMBM2m1lCBvj7YMOGOTaqBAOP7grQ01880=";
+  sha256 = "sha256-d72m2dW8jvM/EjgNSVaKsP5Ip7ioguB61/hy2cWw+dw=";
 
   buildInputs = [
     dbus-glib
