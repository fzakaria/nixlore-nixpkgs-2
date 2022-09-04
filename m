From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] vimPlugins.vim-alayas: init at 2020-07-17
Date: Sun, 04 Sep 2022 21:43:07 +0000
Message-ID: <189775.patch.c0424c215f7d@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/c0424c215f7ddcdb8a1d58d11049bce28a347d54
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8fa28325b8c1..dfa403cc67e9 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7686,6 +7686,18 @@ final: prev:
     meta.homepage = "https://github.com/vim-airline/vim-airline-themes/";
   };
 
+  vim-alayas = buildVimPluginFrom2Nix {
+    pname = "vim-alayas";
+    version = "2020-07-17";
+    src = fetchFromGitHub {
+      owner = "pgdouyon";
+      repo = "vim-alayas";
+      rev = "f3a4dcfbc7eb71e551a5d8e3672e823a3b385ec3";
+      sha256 = "1acb8wkp3szdap4wbbscjdfqxg1zprx3sa6yfzjcjmsgawj28gig";
+    };
+    meta.homepage = "https://github.com/pgdouyon/vim-alayas/";
+  };
+
   vim-alias = buildVimPluginFrom2Nix {
     pname = "vim-alias";
     version = "2021-05-25";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 52e9c21b1379..1ab46a6914b1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -646,6 +646,7 @@ https://github.com/junegunn/vim-after-object/,,
 https://github.com/vim-airline/vim-airline/,,
 https://github.com/enricobacis/vim-airline-clock/,,
 https://github.com/vim-airline/vim-airline-themes/,,
+https://github.com/pgdouyon/vim-alayas/,HEAD,
 https://github.com/Konfekt/vim-alias/,,
 https://github.com/hsanson/vim-android/,,
 https://github.com/osyo-manga/vim-anzu/,,
