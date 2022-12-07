From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] gnome.gnome-klotski: add darwin support
Date: Wed, 07 Dec 2022 19:47:42 +0000
Message-ID: <205028.patch.24ae8152a402@nixpkgs.nixlore.dev>
In-Reply-To: <205028@nixpkgs.nixlore.dev>
References: <205028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205028/commits/24ae8152a402e8f1e0dfb984005cbcbf429a6902
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/games/gnome-klotski/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/games/gnome-klotski/default.nix b/pkgs/desktops/gnome/games/gnome-klotski/default.nix
index e21cceb08509..bdfa9f8ed8f7 100644
--- a/pkgs/desktops/gnome/games/gnome-klotski/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-klotski/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     description = "Slide blocks to solve the puzzle";
     maintainers = teams.gnome.members;
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
