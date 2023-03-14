From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anki: remove an unused symlink
Date: Tue, 14 Mar 2023 22:02:45 +0000
Message-ID: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229/commits/9ce0e05e0905dc4f95aa6909b19ad0cd3461b053
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to Lucio for pointing this one out, appreciated
---
 pkgs/games/anki/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 04fe55746bce..74baea43729e 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -217,7 +217,6 @@ python3.pkgs.buildPythonApplication {
     touch .git/HEAD
 
     ln -vsf ${pyEnv} ./out/pyenv
-    ln -vsf ${pyEnv} ./out/pyenv-qt5
     rsync --chmod +w -avP ${anki-nodemodules}/ out/node_modules/
     ln -vsf out/node_modules node_modules
 
