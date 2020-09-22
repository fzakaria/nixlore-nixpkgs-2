From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! programs.neovim: init
Date: Tue, 22 Sep 2020 23:37:05 +0000
Message-ID: <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
In-Reply-To: <98506@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506/commits/76cecfeda0eb36013d134410b80cfa7280991ba1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/neovim.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index 75d494f5143e..eaf049010ee9 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -72,8 +72,8 @@ in {
           };
       '';
       description = ''
-        Generate your init file from your list of plugins and custom commands,
-        Neovim will then be wrapped to load <command>nvim -u /nix/store/hash-vimrc</command>
+        Generate your init file from your list of plugins and custom commands.
+        Neovim will then be wrapped to load <command>nvim -u /nix/store/<hash>-vimrc</command>
       '';
     };
 
@@ -94,9 +94,7 @@ in {
     runtime = mkOption {
       default = {};
       example = literalExample ''
-        {
         runtime."ftplugin/c.vim".text = "setlocal omnifunc=v:lua.vim.lsp.omnifunc";
-        }
       '';
       description = ''
         Set of files that have to be linked in <filename>runtime</filename>.
