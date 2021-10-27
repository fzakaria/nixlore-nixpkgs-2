From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factorio: set pname
Date: Wed, 27 Oct 2021 14:07:10 +0000
Message-ID: <143164.patch.47e66593e112@nixpkgs.nixlore.dev>
In-Reply-To: <143164@nixpkgs.nixlore.dev>
References: <143164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143164/commits/47e66593e1120a09aeff7ddd6b2e3c6de63033e6
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 9798d659322c..6237dbd3c2d6 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -133,9 +133,9 @@ let
   modDir = factorio-utils.mkModDirDrv mods;
 
   base = with actual; {
-    name = "factorio-${releaseType}-${version}";
+    pname = "factorio-${releaseType}";
 
-    inherit src;
+    inherit version src;
 
     preferLocalBuild = true;
     dontBuild = true;
