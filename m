From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pantheon.wingpanel: remove elementary-gtk-theme from buildInputs
Date: Thu, 17 Mar 2022 14:21:45 +0000
Message-ID: <164602.patch.536f5450b04a@nixpkgs.nixlore.dev>
In-Reply-To: <164602@nixpkgs.nixlore.dev>
References: <164602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164602/commits/536f5450b04ad0387d21a671b25629da61ebb092
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think will work anymore.
The theme is hardcoded and has been added to XDG_DATA_DIRS.
---
 pkgs/desktops/pantheon/desktop/wingpanel/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
index 681b6b30bcb3..b996fdfdd6e5 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/default.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    elementary-gtk-theme
     elementary-icon-theme
     gala
     granite
