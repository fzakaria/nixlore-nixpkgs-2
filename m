From: "Sibyl" <129029530+yebei199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.treesitter-select-nvim: init at 0-unstable-2026-04-05
Date: Mon, 07 Dec 2026 03:34:09 +0000
Message-ID: <598578.patch.81f30b63d137@nixpkgs.nixlore.dev>
In-Reply-To: <598578@nixpkgs.nixlore.dev>
References: <598578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598578/commits/81f30b63d137efc2d32a9a4b8d4cda381c35c887
X-GitHub-Login: yebei199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Lingshinx/treesitter-select.nvim

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e30b626347a8..5f7891853c40 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18530,6 +18530,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  treesitter-select-nvim = buildVimPlugin {
+    pname = "treesitter-select.nvim";
+    version = "0-unstable-2026-04-05";
+    src = fetchFromGitHub {
+      owner = "Lingshinx";
+      repo = "treesitter-select.nvim";
+      rev = "52df681c1d26374c52386dec3535aac4a1340d4a";
+      hash = "sha256-eszPX5Y1b49+zId7TPCX8A9pajPJjAcDQSsXbnmbT0k=";
+    };
+    meta.homepage = "https://github.com/Lingshinx/treesitter-select.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   treesj = buildVimPlugin {
     pname = "treesj";
     version = "0-unstable-2026-09-23";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6dc8e2cc6a24..b38c2d31d1f4 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1321,6 +1321,7 @@ https://github.com/LeonHeidelbach/trailblazer.nvim/,,
 https://github.com/tjdevries/train.nvim/,,
 https://github.com/xiyaowong/transparent.nvim/,,
 https://github.com/MeanderingProgrammer/treesitter-modules.nvim/,,
+https://github.com/Lingshinx/treesitter-select.nvim/,,
 https://github.com/Wansmer/treesj/,,
 https://github.com/aaronik/treewalker.nvim/,,
 https://github.com/tremor-rs/tremor-vim/,,
