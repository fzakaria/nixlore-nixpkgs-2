From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/factorio/default.nix
Date: Wed, 27 Oct 2021 14:07:11 +0000
Message-ID: <143164.patch.b2bf70956ae6@nixpkgs.nixlore.dev>
In-Reply-To: <143164@nixpkgs.nixlore.dev>
References: <143164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143164/commits/b2bf70956ae6909ef6de9b7ca3b8d464e9bd0cbf
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 6237dbd3c2d6..74702a973397 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -134,7 +134,6 @@ let
 
   base = with actual; {
     pname = "factorio-${releaseType}";
-
     inherit version src;
 
     preferLocalBuild = true;
