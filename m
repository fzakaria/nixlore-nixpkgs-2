From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/pantheon: switch to xdg.icons.enable
Date: Tue, 31 May 2022 15:54:11 +0000
Message-ID: <175620.patch.c1559a07fe07@nixpkgs.nixlore.dev>
In-Reply-To: <175620@nixpkgs.nixlore.dev>
References: <175620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175620/commits/c1559a07fe071d2c3bae13042bd16a3b7a8ca0f3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index e3280dd4fb40..8f2c8700abfd 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -183,7 +183,6 @@ in
         gnome-menus
         gnome.adwaita-icon-theme
         gtk3.out
-        hicolor-icon-theme
         onboard
         qgnomeplatform
         sound-theme-freedesktop
@@ -224,6 +223,7 @@ in
       environment.etc."gtk-3.0/settings.ini".source = "${pkgs.pantheon.elementary-default-settings}/etc/gtk-3.0/settings.ini";
 
       xdg.mime.enable = true;
+      xdg.icons.enable = true;
 
       xdg.portal.enable = true;
       xdg.portal.extraPortals = with pkgs.pantheon; [
