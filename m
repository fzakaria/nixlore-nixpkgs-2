From: "Mattherix" <mattherix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.night-theme-switcher: fix unclear-gpl
Date: Fri, 04 Jun 2021 20:08:22 +0000
Message-ID: <125725.patch.feb6a13c19b9@nixpkgs.nixlore.dev>
In-Reply-To: <125725@nixpkgs.nixlore.dev>
References: <125725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125725/commits/feb6a13c19b9e7c273df630820b00e7c1cb8d21e
X-GitHub-Login: Mattherix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix b/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix
index 91cbd6ee624e..a7ee6d566d42 100644
--- a/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix
+++ b/pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Automatically change the GTK theme to dark variant when Night Light activates";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ jonafato ];
     homepage = "https://gitlab.com/rmnvgr/nightthemeswitcher-gnome-shell-extension/";
   };
