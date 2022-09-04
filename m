From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] vimPlugins.vim-yami: init at 2020-01-05
Date: Sun, 04 Sep 2022 21:42:50 +0000
Message-ID: <189775.patch.be060952b367@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/be060952b367ca238e8d1201a9441793a3a2f12b
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e082d1f55500..79759bfa155a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11638,6 +11638,18 @@ final: prev:
     meta.homepage = "https://github.com/mg979/vim-xtabline/";
   };
 
+  vim-yami = buildVimPluginFrom2Nix {
+    pname = "vim-yami";
+    version = "2020-01-05";
+    src = fetchFromGitHub {
+      owner = "danishprakash";
+      repo = "vim-yami";
+      rev = "716fe223a430a1379ef1e4bec84348a2f07430fd";
+      sha256 = "0zfisxps5ssawlf5bimdv3vdjmb4ls5i42kxsvkaifps0qml6mdp";
+    };
+    meta.homepage = "https://github.com/danishprakash/vim-yami/";
+  };
+
   vim-yaml = buildVimPluginFrom2Nix {
     pname = "vim-yaml";
     version = "2021-01-14";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index a3e5f6d99c70..4a75b8c7ca02 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -976,6 +976,7 @@ https://github.com/preservim/vim-wordy/,,
 https://github.com/joonty/vim-xdebug/,,
 https://github.com/lyokha/vim-xkbswitch/,,
 https://github.com/mg979/vim-xtabline/,,
+https://github.com/danishprakash/vim-yami/,HEAD,
 https://github.com/stephpy/vim-yaml/,,
 https://github.com/mindriot101/vim-yapf/,,
 https://github.com/dag/vim2hs/,,
