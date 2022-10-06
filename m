From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] minetestWithMods: remove abandoned mod.
Date: Thu, 06 Oct 2022 12:36:29 +0000
Message-ID: <194749.patch.50afec467af0@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/50afec467af02462e109cac730469ac68b602598
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/mods/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/games/minetest/mods/default.nix b/pkgs/games/minetest/mods/default.nix
index 1150133fcc4e..a516d3ab5730 100644
--- a/pkgs/games/minetest/mods/default.nix
+++ b/pkgs/games/minetest/mods/default.nix
@@ -22,14 +22,6 @@ in
     };
   };
 
-  creaturesMod = buildMod {
-    pname = "creatures";
-    src = fetchGit {
-      url = "https://github.com/MirceaKitsune/minetest_mods_creatures.git";
-      rev = "adca784b964f28f7393669b3da71c99750099e7b";
-    };
-  };
-
   zombiesMod = buildMod {
     pname = "zombies";
     src = fetchGit {
