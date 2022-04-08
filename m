From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.nvim-tabline: init at 2022-03-25
Date: Fri, 08 Apr 2022 21:54:19 +0000
Message-ID: <167930.patch.ab9663248900@nixpkgs.nixlore.dev>
In-Reply-To: <167930@nixpkgs.nixlore.dev>
References: <167930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167930/commits/ab9663248900e692766cebdb79174f0a915e56ab
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index cba02d8a6e8e..48f7902740b2 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5110,6 +5110,18 @@ final: prev:
     meta.homepage = "https://github.com/nvim-pack/nvim-spectre/";
   };
 
+  nvim-tabline = buildVimPluginFrom2Nix {
+    pname = "nvim-tabline";
+    version = "2022-03-25";
+    src = fetchFromGitHub {
+      owner = "seblj";
+      repo = "nvim-tabline";
+      rev = "4f432666230aa743a360b1c6ee415f87407d1d6a";
+      sha256 = "0f9j3hlygh1z294qhwy8n7h7pn3k3s3sq8dmyzcyli188mh6dxvw";
+    };
+    meta.homepage = "https://github.com/seblj/nvim-tabline/";
+  };
+
   nvim-terminal-lua = buildVimPluginFrom2Nix {
     pname = "nvim-terminal.lua";
     version = "2019-10-17";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 90622db06c31..d826ac65cd64 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -430,6 +430,7 @@ https://github.com/gennaro-tedesco/nvim-peekup/,,
 https://github.com/dstein64/nvim-scrollview/,,
 https://github.com/ishan9299/nvim-solarized-lua/,,
 https://github.com/nvim-pack/nvim-spectre/,,
+https://github.com/seblj/nvim-tabline/,HEAD,
 https://github.com/norcalli/nvim-terminal.lua/,,
 https://github.com/kyazdani42/nvim-tree.lua/,,
 https://github.com/nvim-treesitter/nvim-treesitter/,,
