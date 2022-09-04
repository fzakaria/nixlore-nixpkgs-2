From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] minetestWithMods: removed discarded set fields from function call.
Date: Sun, 04 Sep 2022 12:51:18 +0000
Message-ID: <189724.patch.a5271bec01b6@nixpkgs.nixlore.dev>
In-Reply-To: <189724@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724/commits/a5271bec01b69701f6938b0bf0b51e72587bccbe
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 406ffcd95bde..08797568dcf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31881,8 +31881,6 @@ with pkgs;
   minetestWithMods = import ../games/minetest/minetest-with-mods.nix
                                 pkgs
                                 {
-                                    inherit symlinkJoin;
-                                    inherit makeWrapper;
                                     inherit minetest-mods;
                                     inherit minetest;
                                   };
