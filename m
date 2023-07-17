From: "SEKUN" <software@sekun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: 1.19.3.375 -> 1.20.1.83
Date: Mon, 17 Jul 2023 16:12:59 +0000
Message-ID: <244001.patch.ae910ed9b8b6@nixpkgs.nixlore.dev>
In-Reply-To: <244001@nixpkgs.nixlore.dev>
References: <244001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244001/commits/ae910ed9b8b6fd040c452a968c8cd0dc0b2f5c75
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 930b4462a7bd..2fa4545362da 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "papermc";
-  version = "1.19.3.375";
+  version = "1.20.1.83";
 
   jar = let
     mcVersion = lib.versions.pad 3 version;
     buildNum = builtins.elemAt (lib.versions.splitVersion version) 3;
   in fetchurl {
     url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
-    sha256 = "sha256-NAl4+mCkO6xQQpIx2pd9tYX2N8VQa+2dmFwyBNbDa10=";
+    sha256 = "sha256-HQpc3MOXa1wkXqgm9ciQj04FUIyuupnYiu+2RZ/sXE4=";
   };
 
   preferLocalBuild = true;
