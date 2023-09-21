From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/vim/plugins/overrides.nix
Date: Thu, 21 Sep 2023 21:58:10 +0000
Message-ID: <256584.patch.bae2d623a9f5@nixpkgs.nixlore.dev>
In-Reply-To: <256584@nixpkgs.nixlore.dev>
References: <256584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256584/commits/bae2d623a9f5b9f3d61eafe5d9e6aecac597a8ed
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index e04f470c3ffb..5ed23d110f5f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -851,7 +851,7 @@ self: super: {
   };
 
   nvim-navbuddy = super.nvim-navbuddy.overrideAttrs {
-    dependencies = with self; [ nvim-lspconfig nvim-navic  ];
+    dependencies = with self; [ nui-nvim nvim-lspconfig nvim-navic ];
   };
 
   vim-mediawiki-editor = super.vim-mediawiki-editor.overrideAttrs {
