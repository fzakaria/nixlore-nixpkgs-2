From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.haskell-snake: fix typo
Date: Mon, 08 May 2023 16:28:18 +0000
Message-ID: <230724.patch.c1356da2df99@nixpkgs.nixlore.dev>
In-Reply-To: <230724@nixpkgs.nixlore.dev>
References: <230724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230724/commits/c1356da2df99fba319a5e9c060c5042b35b3f006
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"implemetation" -> "implementation"
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21d065b4a97d..ecd9b78f9086 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -132003,7 +132003,7 @@ self: {
        executableHaskellDepends = [
          base containers lens linear mtl random sdl2 sdl2-ttf text vector
        ];
-       description = "Snake game implemetation in Haskell using SDL2";
+       description = "Snake game implementation in Haskell using SDL2";
        license = lib.licenses.gpl3Only;
        badPlatforms = lib.platforms.darwin;
        hydraPlatforms = lib.platforms.none;
