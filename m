From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] kakounePlugins.kakoune-palette: init at 2019-09-16
Date: Tue, 30 Mar 2021 20:28:31 +0000
Message-ID: <118109.patch.3c666c4f9320@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/3c666c4f932067c24e84875df63483a326262143
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 6b08ae3c1beb..76a34cdc06f6 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -123,6 +123,18 @@ let
     meta.homepage = "https://github.com/occivink/kakoune-gdb/";
   };
 
+  kakoune-palette = buildKakounePluginFrom2Nix {
+    pname = "kakoune-palette";
+    version = "2019-09-16";
+    src = fetchFromGitHub {
+      owner = "Delapouite";
+      repo = "kakoune-palette";
+      rev = "052cab5f48578679d94717ed5f62429be9865d5d";
+      sha256 = "1p9mpzx6i816pcw9sala2kvy0ky39kwccxgsf3y3bpw6m8pi6kby";
+    };
+    meta.homepage = "https://github.com/Delapouite/kakoune-palette/";
+  };
+
   kakoune-rainbow = buildKakounePluginFrom2Nix {
     pname = "kakoune-rainbow";
     version = "2020-09-01";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index e69e04997b01..ac07d09418d6 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -8,6 +8,7 @@ andreyorst/smarttab.kak
 danr/kakoune-easymotion
 Delapouite/kakoune-buffers
 Delapouite/kakoune-colors
+Delapouite/kakoune-palette
 Delapouite/kakoune-registers
 enricozb/tabs.kak@main
 greenfork/active-window.kak
