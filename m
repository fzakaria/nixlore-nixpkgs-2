From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] kakounePlugins.kakoune-find: init at 2021-03-30
Date: Tue, 30 Mar 2021 20:28:37 +0000
Message-ID: <118109.patch.a2dcfa9eb8a7@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/a2dcfa9eb8a700ad08d50c614aa67aab476a2a21
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 6ebaffca7243..d1fe4039984a 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -124,6 +124,18 @@ let
     meta.homepage = "https://github.com/kakoune-editor/kakoune-extra-filetypes/";
   };
 
+  kakoune-find = buildKakounePluginFrom2Nix {
+    pname = "kakoune-find";
+    version = "2021-03-30";
+    src = fetchFromGitHub {
+      owner = "occivink";
+      repo = "kakoune-find";
+      rev = "cd6efb6da4ab7460ff8d87e27a4bf134b4632244";
+      sha256 = "0y0bz65wmv9yswp63367w3fziy5k9ckzxy1m9bm1vn523a8ipc1f";
+    };
+    meta.homepage = "https://github.com/occivink/kakoune-find/";
+  };
+
   kakoune-gdb = buildKakounePluginFrom2Nix {
     pname = "kakoune-gdb";
     version = "2021-03-03";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 46a010e46379..d052d2126e45 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -23,6 +23,7 @@ kakounedotcom/prelude.kak
 listentolist/kakoune-rainbow
 mayjs/openscad.kak
 occivink/kakoune-buffer-switcher
+occivink/kakoune-find
 occivink/kakoune-gdb
 occivink/kakoune-phantom-selection
 occivink/kakoune-snippets
