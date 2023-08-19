From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openarena: fix desktop item `desktopName` attribute
Date: Sat, 19 Aug 2023 14:37:48 +0000
Message-ID: <250195.patch.105e0258d0cc@nixpkgs.nixlore.dev>
In-Reply-To: <250195@nixpkgs.nixlore.dev>
References: <250195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250195/commits/105e0258d0cca37572a18305efaf7cdd2e0b1988
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openarena/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
index a90a6752ac8b..30f221902f77 100644
--- a/pkgs/games/openarena/default.nix
+++ b/pkgs/games/openarena/default.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
       exec = "openarena";
       icon = "openarena";
       comment = "A fast-paced 3D first-person shooter, similar to id Software Inc.'s Quake III Arena";
-      desktopName = "openarena";
+      desktopName = "OpenArena";
       categories = [ "Game" "ActionGame" ];
     })
   ];
