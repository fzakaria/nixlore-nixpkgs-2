From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.select-and-search: init at 2014-08-04
Date: Mon, 07 Feb 2022 17:25:36 +0000
Message-ID: <158492.patch.4612e133d8bb@nixpkgs.nixlore.dev>
In-Reply-To: <158492@nixpkgs.nixlore.dev>
References: <158492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158492/commits/4612e133d8bb2c7c3e319e6fa43c304c0c9eb177
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 4509540b2379..c1decfe92e64 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -5783,6 +5783,18 @@ final: prev:
     meta.homepage = "https://github.com/RobertAudi/securemodelines/";
   };
 
+  select-and-search = buildVimPluginFrom2Nix {
+    pname = "select-and-search";
+    version = "2014-08-04";
+    src = fetchFromGitHub {
+      owner = "luochen1990";
+      repo = "select-and-search";
+      rev = "6d599c6d64201c0a15a57b650bfa1ec90c1e4052";
+      sha256 = "1wd3q8qi8dmjv99x6xlj819gbqj3yh7yn5fa5iid72nylwfh4il0";
+    };
+    meta.homepage = "https://github.com/luochen1990/select-and-search/";
+  };
+
   self = buildVimPluginFrom2Nix {
     pname = "self";
     version = "2014-05-28";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 55a0f553cd9f..968f6ab1e838 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -434,6 +434,7 @@ lukaszkorecki/workflowish
 lumiliet/vim-twig
 luochen1990/indent-detector.vim
 luochen1990/rainbow
+luochen1990/select-and-search
 luukvbaal/stabilize.nvim
 lyokha/vim-xkbswitch
 m-pilia/vim-ccls
