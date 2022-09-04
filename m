From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] minetestWithMods: remove abandoned mod.
Date: Sun, 04 Sep 2022 12:51:15 +0000
Message-ID: <189724.patch.4468f6ed2756@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/4468f6ed2756e034b55301a2ef48ed07d26dab1e
X-GitHub-Login: hllizi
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
