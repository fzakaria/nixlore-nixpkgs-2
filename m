From: "Sofi" <sofi+git@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ferium: add imsofi as maintainer
Date: Wed, 20 Jul 2022 22:09:28 +0000
Message-ID: <182275.patch.44a67dc05717@nixpkgs.nixlore.dev>
In-Reply-To: <182275@nixpkgs.nixlore.dev>
References: <182275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182275/commits/44a67dc05717d3a1e6dbda23e5d8cfc4c69cedc7
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ferium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ferium/default.nix b/pkgs/games/ferium/default.nix
index 2b2a26dc200f..09617a334774 100644
--- a/pkgs/games/ferium/default.nix
+++ b/pkgs/games/ferium/default.nix
@@ -25,6 +25,6 @@ rustPlatform.buildRustPackage rec {
     description = "Fast and multi-source CLI program for managing Minecraft mods and modpacks from Modrinth, CurseForge, and GitHub Releases";
     homepage = "https://github.com/gorilla-devs/ferium";
     license = licenses.mpl20;
-    maintainers = [ maintainers.leo60228 ];
+    maintainers = with maintainers; [ leo60228 imsofi ];
   };
 }
