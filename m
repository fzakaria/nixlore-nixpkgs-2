From: =?utf-8?q?Micha=C5=82_Kie=C5=82bowicz?= <mpkielbowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.lf-vim: switch dependency to vim-floaterm
Date: Wed, 10 Mar 2021 10:08:38 +0000
Message-ID: <115736.patch.c54bb3db41f9@nixpkgs.nixlore.dev>
In-Reply-To: <115736@nixpkgs.nixlore.dev>
References: <115736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115736/commits/c54bb3db41f9f181e9be6f4aa5d4d0adf74f1555
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch `lf-vim` dependency from `vim-bbye` to `vim-floaterm` because of https://github.com/ptzz/lf.vim/commit/9cc8789af29471ffaab637303baa67737215a1c6
---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 6ae6a42fac2a..90dce90b072d 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -656,7 +656,7 @@ self: super: {
   });
 
   lf-vim = super.lf-vim.overrideAttrs (old: {
-    dependencies = with super; [ vim-bbye ];
+    dependencies = with super; [ vim-floaterm ];
   });
 
   vim-stylish-haskell = super.vim-stylish-haskell.overrideAttrs (old: {
