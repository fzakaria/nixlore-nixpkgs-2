From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] gnome.gnome-tetravex: add darwin support
Date: Wed, 07 Dec 2022 19:47:49 +0000
Message-ID: <205028.patch.436ae0170854@nixpkgs.nixlore.dev>
In-Reply-To: <205028@nixpkgs.nixlore.dev>
References: <205028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205028/commits/436ae01708544d80785246b10f3085ac31b4e611
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/games/gnome-tetravex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/games/gnome-tetravex/default.nix b/pkgs/desktops/gnome/games/gnome-tetravex/default.nix
index 6578bf7c0589..46e512ad316a 100644
--- a/pkgs/desktops/gnome/games/gnome-tetravex/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-tetravex/default.nix
@@ -71,6 +71,6 @@ stdenv.mkDerivation rec {
     description = "Complete the puzzle by matching numbered tiles";
     maintainers = teams.gnome.members;
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
