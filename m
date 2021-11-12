From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vimPlugins.headwind-nvim: init at 2021-05-28
Date: Fri, 12 Nov 2021 13:33:25 +0000
Message-ID: <145631.patch.e172cb9c1d36@nixpkgs.nixlore.dev>
In-Reply-To: <145631@nixpkgs.nixlore.dev>
References: <145631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145631/commits/e172cb9c1d360647d08dbaf1a97547334a21f92c
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 98fd6ab8b656..3c69d576216d 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -2445,6 +2445,18 @@ final: prev:
     meta.homepage = "https://github.com/travitch/hasksyn/";
   };
 
+  headwind-nvim = buildVimPluginFrom2Nix {
+    pname = "headwind.nvim";
+    version = "2021-05-28";
+    src = fetchFromGitHub {
+      owner = "steelsojka";
+      repo = "headwind.nvim";
+      rev = "b2664dc04b197a9c2c05820c5a28d2089d43b5a0";
+      sha256 = "1wrwk0k13l7vip1kz1ncjyfhj3x0jd6nf88ggjj8q4hh01qpywk3";
+    };
+    meta.homepage = "https://github.com/steelsojka/headwind.nvim/";
+  };
+
   hiPairs = buildVimPluginFrom2Nix {
     pname = "hiPairs";
     version = "2020-12-10";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 827330486817..b0d37c50bf6f 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -722,6 +722,7 @@ sonph/onehalf
 sotte/presenting.vim
 srcery-colors/srcery-vim
 steelsojka/completion-buffers
+steelsojka/headwind.nvim@main
 steelsojka/pears.nvim
 stefandtw/quickfix-reflector.vim
 stephpy/vim-yaml
