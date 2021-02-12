From: "jupblb" <mpkielbowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Override bclose-vim with vim-bbye as dependency for lf-vim
Date: Fri, 12 Feb 2021 08:26:40 +0000
Message-ID: <112870.patch.9cdd7aedb096@nixpkgs.nixlore.dev>
In-Reply-To: <112870@nixpkgs.nixlore.dev>
References: <112870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112870/commits/9cdd7aedb096aed051fcd31e26c43ae61aed9604
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 7f519f510189..9b1aa6cd0510 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -658,7 +658,7 @@ self: super: {
   });
 
   lf-vim = super.lf-vim.overrideAttrs (old: {
-    dependencies = with super; [ bclose-vim ];
+    dependencies = with super; [ vim-bbye ];
   });
 
   vim-stylish-haskell = super.vim-stylish-haskell.overrideAttrs (old: {
