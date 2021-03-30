From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] kakounePlugins.kakoune-sudo-write: init at 2020-07-07
Date: Tue, 30 Mar 2021 20:28:39 +0000
Message-ID: <118109.patch.37b31f115483@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/37b31f1154832438f311c8c1332d312ac1d92e7f
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index fee561ad6309..f941e13cd692 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -220,6 +220,18 @@ let
     meta.homepage = "https://github.com/occivink/kakoune-snippets/";
   };
 
+  kakoune-sudo-write = buildKakounePluginFrom2Nix {
+    pname = "kakoune-sudo-write";
+    version = "2020-07-07";
+    src = fetchFromGitHub {
+      owner = "occivink";
+      repo = "kakoune-sudo-write";
+      rev = "abe6bd6d6e111957d7e84e790e682955b8b319c6";
+      sha256 = "05b6hxsqvh3kmi7f139rihx0i9fn2j5fjz7yzy1g4flm8lb0h129";
+    };
+    meta.homepage = "https://github.com/occivink/kakoune-sudo-write/";
+  };
+
   kakoune-surround = buildKakounePluginFrom2Nix {
     pname = "kakoune-surround";
     version = "2018-09-17";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 7ca40740dbd5..67d7dbf01070 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -28,5 +28,6 @@ occivink/kakoune-find
 occivink/kakoune-gdb
 occivink/kakoune-phantom-selection
 occivink/kakoune-snippets
+occivink/kakoune-sudo-write
 occivink/kakoune-vertical-selection
 ul/kak-tree
