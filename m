From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] gnome.gnome-robots: add darwin support
Date: Wed, 07 Dec 2022 19:47:45 +0000
Message-ID: <205028.patch.d2e1ec446e05@nixpkgs.nixlore.dev>
In-Reply-To: <205028@nixpkgs.nixlore.dev>
References: <205028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205028/commits/d2e1ec446e0594b927483bdddccf0644c9724f3f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/games/gnome-robots/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/games/gnome-robots/default.nix b/pkgs/desktops/gnome/games/gnome-robots/default.nix
index c9f7cbfc213b..e8b5d48efca1 100644
--- a/pkgs/desktops/gnome/games/gnome-robots/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-robots/default.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     description = "Avoid the robots and make them crash into each other";
     maintainers = teams.gnome.members;
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
