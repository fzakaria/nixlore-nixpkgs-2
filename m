From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] kakounePlugins.kakoune-phantom-selection: init at 2021-03-30
Date: Tue, 30 Mar 2021 20:28:34 +0000
Message-ID: <118109.patch.faaa77f6457e@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/faaa77f6457e29f4bdd015ec14f4ccd061fecea8
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 574c58c54506..660e2995c621 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -148,6 +148,18 @@ let
     meta.homepage = "https://github.com/Delapouite/kakoune-palette/";
   };
 
+  kakoune-phantom-selection = buildKakounePluginFrom2Nix {
+    pname = "kakoune-phantom-selection";
+    version = "2021-03-30";
+    src = fetchFromGitHub {
+      owner = "occivink";
+      repo = "kakoune-phantom-selection";
+      rev = "034d7a79f7f07e659e632468ef64c48ae82730f2";
+      sha256 = "0bwa6r7nqysjchsfjpj6jbxwvqb3dflh1ygij3pnyn29jplc8068";
+    };
+    meta.homepage = "https://github.com/occivink/kakoune-phantom-selection/";
+  };
+
   kakoune-rainbow = buildKakounePluginFrom2Nix {
     pname = "kakoune-rainbow";
     version = "2020-09-01";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 3038a08c3180..7e60460925d9 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -22,6 +22,7 @@ listentolist/kakoune-rainbow
 mayjs/openscad.kak
 occivink/kakoune-buffer-switcher
 occivink/kakoune-gdb
+occivink/kakoune-phantom-selection
 occivink/kakoune-snippets
 occivink/kakoune-vertical-selection
 ul/kak-tree
