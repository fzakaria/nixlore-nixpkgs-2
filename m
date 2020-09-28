From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.neovim: fix documentation
Date: Mon, 28 Sep 2020 18:48:36 +0000
Message-ID: <99023.patch.1749397fb175@nixpkgs.nixlore.dev>
In-Reply-To: <99023@nixpkgs.nixlore.dev>
References: <99023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99023/commits/1749397fb17580df41575b37a52e9ee0fadfaba8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brackets broke doc generation on master
---
 nixos/modules/programs/neovim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index eaf049010ee9..0a1a2ac2b752 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -73,7 +73,7 @@ in {
       '';
       description = ''
         Generate your init file from your list of plugins and custom commands.
-        Neovim will then be wrapped to load <command>nvim -u /nix/store/<hash>-vimrc</command>
+        Neovim will then be wrapped to load <command>nvim -u /nix/store/<replaceable>hash</replaceable>-vimrc</command>
       '';
     };
 
