From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] kakounePlugins.kakoune-snippets: init at 2019-07-02
Date: Tue, 30 Mar 2021 20:28:30 +0000
Message-ID: <118109.patch.ea02b93fcd0b@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/ea02b93fcd0b4aeb1b4457d4631dafb53b8b712a
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index dcc4c4876a26..6b08ae3c1beb 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -147,6 +147,18 @@ let
     meta.homepage = "https://github.com/Delapouite/kakoune-registers/";
   };
 
+  kakoune-snippets = buildKakounePluginFrom2Nix {
+    pname = "kakoune-snippets";
+    version = "2019-07-02";
+    src = fetchFromGitHub {
+      owner = "occivink";
+      repo = "kakoune-snippets";
+      rev = "94931c20fa009e2a1cb2f115d8885c257582851c";
+      sha256 = "1ia2c2zpid691h2r703d3q4pyshl2l63xniw93s7s50kabcldibc";
+    };
+    meta.homepage = "https://github.com/occivink/kakoune-snippets/";
+  };
+
   kakoune-surround = buildKakounePluginFrom2Nix {
     pname = "kakoune-surround";
     version = "2018-09-17";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 7c8cc15e742f..e69e04997b01 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -20,4 +20,5 @@ listentolist/kakoune-rainbow
 mayjs/openscad.kak
 occivink/kakoune-buffer-switcher
 occivink/kakoune-gdb
+occivink/kakoune-snippets
 occivink/kakoune-vertical-selection
