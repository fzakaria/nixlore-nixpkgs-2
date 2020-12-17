From: "Eric Wolf" <eric.wolf@lindenbaum.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.vim-erlang-omnicomplete: init at 2020-08-29
Date: Thu, 17 Dec 2020 10:57:34 +0000
Message-ID: <107093.patch.4713f3e3b66d@nixpkgs.nixlore.dev>
In-Reply-To: <107093@nixpkgs.nixlore.dev>
References: <107093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107093/commits/4713f3e3b66deeaf5c85ff981cc6d4536dfd4859
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index aade3361d866..afbb58157476 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4897,6 +4897,18 @@ let
     meta.homepage = "https://github.com/vim-erlang/vim-erlang-compiler/";
   };
 
+  vim-erlang-omnicomplete = buildVimPluginFrom2Nix {
+    pname = "vim-erlang-omnicomplete";
+    version = "2020-08-29";
+    src = fetchFromGitHub {
+      owner = "vim-erlang";
+      repo = "vim-erlang-omnicomplete";
+      rev = "2f980dd8f1861e00ea14dcd5ecc370e71af695fb";
+      sha256 = "1i3c7ybahmb4az2njzvfnvx39bqiyqhf43n32rhpc3xg05y3bk7d";
+    };
+    meta.homepage = "https://github.com/vim-erlang/vim-erlang-omnicomplete/";
+  };
+
   vim-erlang-runtime = buildVimPluginFrom2Nix {
     pname = "vim-erlang-runtime";
     version = "2020-11-22";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index a647810ef6c4..63da5d465ab7 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -591,6 +591,7 @@ vigoux/LanguageTool.nvim
 vim-airline/vim-airline
 vim-airline/vim-airline-themes
 vim-erlang/vim-erlang-compiler
+vim-erlang/vim-erlang-omnicomplete
 vim-erlang/vim-erlang-runtime
 vim-pandoc/vim-pandoc
 vim-pandoc/vim-pandoc-after
