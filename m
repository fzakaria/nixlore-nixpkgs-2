From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.select-and-search: init at 2014-08-04
Date: Thu, 10 Feb 2022 03:45:18 +0000
Message-ID: <158880.patch.c28b245b3322@nixpkgs.nixlore.dev>
In-Reply-To: <158880@nixpkgs.nixlore.dev>
References: <158880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158880/commits/c28b245b3322edff57b16e6678c1cba42192cd0e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index c04241cf6bf0..3ed6fa9590cb 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -5771,6 +5771,18 @@ final: prev:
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
index 2eb2f11d28b1..d5a4a9e786fc 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -431,6 +431,7 @@ lukaszkorecki/workflowish
 lumiliet/vim-twig
 luochen1990/indent-detector.vim
 luochen1990/rainbow
+luochen1990/select-and-search
 luukvbaal/stabilize.nvim
 lyokha/vim-xkbswitch
 machakann/vim-highlightedyank
