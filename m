From: "Darwin Corn" <me@ndarwincorn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] vimPlugins.ncm2-html-subscope: init at 2018-07-01
Date: Sun, 19 Jul 2020 00:07:54 +0000
Message-ID: <93449.patch.03d2363641bc@nixpkgs.nixlore.dev>
In-Reply-To: <93449@nixpkgs.nixlore.dev>
References: <93449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93449/commits/03d2363641bc5cff7bcabc9f4a454dd3fb341631
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 74ec189cc5f0..b129667546ff 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -2278,6 +2278,18 @@ let
     meta.homepage = "https://github.com/ncm2/ncm2-github/";
   };
 
+  ncm2-html-subscope = buildVimPluginFrom2Nix {
+    pname = "ncm2-html-subscope";
+    version = "2018-07-01";
+    src = fetchFromGitHub {
+      owner = "ncm2";
+      repo = "ncm2-html-subscope";
+      rev = "8294cf1bb55fb805454a9230aeb91dbb0f733a14";
+      sha256 = "19h1jjqv6jwv5fnxxa6gv0qiyc3rbnxf0zibqxzdclmskrdgjacq";
+    };
+    meta.homepage = "https://github.com/ncm2/ncm2-html-subscope/";
+  };
+
   ncm2-jedi = buildVimPluginFrom2Nix {
     pname = "ncm2-jedi";
     version = "2019-11-19";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 29b082948852..635c7bf29dba 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -320,6 +320,7 @@ ncm2/ncm2
 ncm2/ncm2-bufword
 ncm2/ncm2-cssomni
 ncm2/ncm2-github
+ncm2/ncm2-html-subscope
 ncm2/ncm2-jedi
 ncm2/ncm2-path
 ncm2/ncm2-tmux
