From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: add coc-{clangd,cmake,texlab}
Date: Mon, 22 Feb 2021 00:53:49 +0000
Message-ID: <113966.patch.ee74a4f5dc51@nixpkgs.nixlore.dev>
In-Reply-To: <113966@nixpkgs.nixlore.dev>
References: <113966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113966/commits/ee74a4f5dc513689a3bc41bb09ecaaefd5f49933
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 49c81d533a87..6ae6a42fac2a 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -788,6 +788,8 @@ self: super: {
 } // (
   let
     nodePackageNames = [
+      "coc-clangd"
+      "coc-cmake"
       "coc-css"
       "coc-diagnostic"
       "coc-emmet"
@@ -805,8 +807,8 @@ self: super: {
       "coc-metals"
       "coc-pairs"
       "coc-prettier"
-      "coc-python"
       "coc-pyright"
+      "coc-python"
       "coc-r-lsp"
       "coc-rls"
       "coc-rust-analyzer"
@@ -815,6 +817,7 @@ self: super: {
       "coc-solargraph"
       "coc-stylelint"
       "coc-tabnine"
+      "coc-texlab"
       "coc-tslint"
       "coc-tslint-plugin"
       "coc-tsserver"
