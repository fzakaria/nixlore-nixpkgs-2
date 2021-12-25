From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.vim-syntax-vidir-ls: init at 2019-04-02
Date: Sat, 25 Dec 2021 00:03:45 +0000
Message-ID: <152047.patch.a11d10c6746d@nixpkgs.nixlore.dev>
In-Reply-To: <152047@nixpkgs.nixlore.dev>
References: <152047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152047/commits/a11d10c6746d6abb827037efee8c628792fe72cd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 74490599fc1b..f802b89216b3 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -10340,6 +10340,18 @@ final: prev:
     meta.homepage = "https://github.com/machakann/vim-swap/";
   };
 
+  vim-syntax-vidir-ls = buildVimPluginFrom2Nix {
+    pname = "vim-syntax-vidir-ls";
+    version = "2019-04-02";
+    src = fetchFromGitHub {
+      owner = "trapd00r";
+      repo = "vim-syntax-vidir-ls";
+      rev = "2b64ff03eb1a523fe0528e69804c5d19d8a809d7";
+      sha256 = "14k1ka3x4sl86hb31b5ylhq41a2pd2szh09bldh1sqdnqqvlx3ii";
+    };
+    meta.homepage = "https://github.com/trapd00r/vim-syntax-vidir-ls/";
+  };
+
   vim-SyntaxRange = buildVimPluginFrom2Nix {
     pname = "vim-SyntaxRange";
     version = "2021-01-16";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index ce0eb0f0eab1..9cbeb14d2fa0 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -826,6 +826,7 @@ tpope/vim-surround
 tpope/vim-tbone
 tpope/vim-unimpaired
 tpope/vim-vinegar
+trapd00r/vim-syntax-vidir-ls
 travitch/hasksyn
 tremor-rs/tremor-vim
 triglav/vim-visual-increment
