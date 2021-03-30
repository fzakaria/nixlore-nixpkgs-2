From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] kakounePlugins.kakoune-gdb: init at 2021-03-03
Date: Tue, 30 Mar 2021 20:28:24 +0000
Message-ID: <118109.patch.14ac11716c16@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/14ac11716c16aac43768b2bdc6a637cf94a1b6c8
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index b34c72e4ffbb..217b699b3d1a 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -99,6 +99,18 @@ let
     meta.homepage = "https://github.com/kakoune-editor/kakoune-extra-filetypes/";
   };
 
+  kakoune-gdb = buildKakounePluginFrom2Nix {
+    pname = "kakoune-gdb";
+    version = "2021-03-03";
+    src = fetchFromGitHub {
+      owner = "occivink";
+      repo = "kakoune-gdb";
+      rev = "e24d0eabbd0b6b277385448ff158434d249b9690";
+      sha256 = "17g5bd7yk3d8j6qlbrz1knphjls2s47k6sj2c7a9nyzyiw8821yp";
+    };
+    meta.homepage = "https://github.com/occivink/kakoune-gdb/";
+  };
+
   kakoune-rainbow = buildKakounePluginFrom2Nix {
     pname = "kakoune-rainbow";
     version = "2020-09-01";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index b18741460890..9ff711a327b4 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -14,4 +14,5 @@ kakounedotcom/prelude.kak
 listentolist/kakoune-rainbow
 mayjs/openscad.kak
 occivink/kakoune-buffer-switcher
+occivink/kakoune-gdb
 occivink/kakoune-vertical-selection
