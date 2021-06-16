From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.appindicator: 37 -> 40
Date: Wed, 16 Jun 2021 04:37:44 +0000
Message-ID: <127036.patch.f4b053263a9e@nixpkgs.nixlore.dev>
In-Reply-To: <127036@nixpkgs.nixlore.dev>
References: <127036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127036/commits/f4b053263a9ee28970a0b2cf66ec57886e954ebc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/appindicator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/appindicator/default.nix b/pkgs/desktops/gnome/extensions/appindicator/default.nix
index 65576d292a8d..886624513c02 100644
--- a/pkgs/desktops/gnome/extensions/appindicator/default.nix
+++ b/pkgs/desktops/gnome/extensions/appindicator/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-appindicator";
-  version = "37";
+  version = "40";
 
   src = fetchFromGitHub {
     owner = "Ubuntu";
     repo = "gnome-shell-extension-appindicator";
     rev = "v${version}";
-    sha256 = "1yss91n94laakzhym409iyjs5gwhln2pkq0zrdrsxc3z70zlslxl";
+    sha256 = "sha256-UewY+tp3mEChF/eFG+pLzwgJprm/r6R4Vq0haficaVw=";
   };
 
   # This package has a Makefile, but it's used for building a zip for
