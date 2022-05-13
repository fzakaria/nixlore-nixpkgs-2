From: "Mr Hedgehog" <hedgehog@mrhedgehog.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] vimPlugins.cmp-greek: init at 2022-01-10
Date: Fri, 13 May 2022 12:45:42 +0000
Message-ID: <172862.patch.cbaec802b4c3@nixpkgs.nixlore.dev>
In-Reply-To: <172862@nixpkgs.nixlore.dev>
References: <172862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172862/commits/cbaec802b4c39b8388136a6bc1de7c2b945e4ab3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4e8395a537bf..4eac151b8875 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1276,6 +1276,18 @@ final: prev:
     meta.homepage = "https://github.com/petertriho/cmp-git/";
   };
 
+  cmp-greek = buildVimPluginFrom2Nix {
+    pname = "cmp-greek";
+    version = "2022-01-10";
+    src = fetchFromGitHub {
+      owner = "max397574";
+      repo = "cmp-greek";
+      rev = "799110b976f9194055e9d506931ac38171bc6bcd";
+      sha256 = "049xi4ifla86fd5k68vqxwxxq5hg05y24z7yqg671hbw3lzpi0h9";
+    };
+    meta.homepage = "https://github.com/max397574/cmp-greek/";
+  };
+
   cmp-latex-symbols = buildVimPluginFrom2Nix {
     pname = "cmp-latex-symbols";
     version = "2021-09-10";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 7d9e32f6d888..901f177fa0a1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -107,6 +107,7 @@ https://github.com/mtoohey31/cmp-fish/,HEAD,
 https://github.com/tzachar/cmp-fuzzy-buffer/,HEAD,
 https://github.com/tzachar/cmp-fuzzy-path/,HEAD,
 https://github.com/petertriho/cmp-git/,HEAD,
+https://github.com/max397574/cmp-greek/,HEAD,
 https://github.com/kdheepak/cmp-latex-symbols/,,
 https://github.com/notomo/cmp-neosnippet/,HEAD,
 https://github.com/David-Kunz/cmp-npm/,HEAD,
