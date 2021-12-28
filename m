From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.power-manager: update homepage
Date: Tue, 28 Dec 2021 17:09:39 +0000
Message-ID: <152476.patch.c40db3150d93@nixpkgs.nixlore.dev>
In-Reply-To: <152476@nixpkgs.nixlore.dev>
References: <152476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152476/commits/c40db3150d93032db6385bab726b53c2768d1795
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/apps/gnome-power-manager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix b/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
index 0337f70a20e5..a883067e7804 100644
--- a/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "https://projects-old.gnome.org/gnome-power-manager/";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-power-manager";
     description = "View battery and power statistics provided by UPower";
     maintainers = teams.gnome.members;
     license = licenses.gpl2Plus;
