From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] vimPlugins.candle-grey: init at 2022-06-28
Date: Sun, 04 Sep 2022 21:42:58 +0000
Message-ID: <189775.patch.e8cbbf569810@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/e8cbbf569810e8de47270d2c7a4110304a2fad91
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index a44884717c84..796bbe992ce6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -940,6 +940,18 @@ final: prev:
     meta.homepage = "https://github.com/bkad/camelcasemotion/";
   };
 
+  candle-grey = buildVimPluginFrom2Nix {
+    pname = "candle-grey";
+    version = "2022-06-28";
+    src = fetchFromGitHub {
+      owner = "aditya-azad";
+      repo = "candle-grey";
+      rev = "c21bd19db706dad3481b3b95236bfe1d75dd470f";
+      sha256 = "148d5cks1g8w89vjgds2awq6wh8r4hj4dbl09vmr0j230xx9ka0h";
+    };
+    meta.homepage = "https://github.com/aditya-azad/candle-grey/";
+  };
+
   caw-vim = buildVimPluginFrom2Nix {
     pname = "caw.vim";
     version = "2021-09-20";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 2202f5bf55f1..f300d9ed858c 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -78,6 +78,7 @@ https://github.com/akinsho/bufferline.nvim/,,
 https://github.com/mattn/calendar-vim/,,mattn-calendar-vim
 https://github.com/itchyny/calendar.vim/,,
 https://github.com/bkad/camelcasemotion/,,
+https://github.com/aditya-azad/candle-grey/,HEAD,
 https://github.com/tyru/caw.vim/,,
 https://github.com/ms-jpq/chadtree/,,chad
 https://github.com/vim-scripts/changeColorScheme.vim/,,
