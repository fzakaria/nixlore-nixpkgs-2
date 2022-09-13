From: "Johannes Maier" <johannes.maier@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angband: add kenran to maintainers
Date: Tue, 13 Sep 2022 06:51:19 +0000
Message-ID: <191017.patch.9c1bc56fdd74@nixpkgs.nixlore.dev>
In-Reply-To: <191017@nixpkgs.nixlore.dev>
References: <191017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191017/commits/9c1bc56fdd74f81c8c390b256abcd45b1cbc74bb
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/angband/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
index 28de108ca7fa..6c34176be375 100644
--- a/pkgs/games/angband/default.nix
+++ b/pkgs/games/angband/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://angband.github.io/angband";
     description = "A single-player roguelike dungeon exploration game";
-    maintainers = [ ];
+    maintainers = [ maintainers.kenran ];
     license = licenses.gpl2;
   };
 }
