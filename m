From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] kakounePlugins.kaktree: init at 2021-02-26
Date: Tue, 30 Mar 2021 20:28:32 +0000
Message-ID: <118109.patch.33bcf244ba6c@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/33bcf244ba6cc8bb5e2915fcc79900a86607df31
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 76a34cdc06f6..278ab3bfcef8 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -195,6 +195,18 @@ let
     meta.homepage = "https://github.com/occivink/kakoune-vertical-selection/";
   };
 
+  kaktree = buildKakounePluginFrom2Nix {
+    pname = "kaktree";
+    version = "2021-02-26";
+    src = fetchFromGitHub {
+      owner = "andreyorst";
+      repo = "kaktree";
+      rev = "34ae50bb2f1234a37cfdcd29fb647792ecd3010a";
+      sha256 = "0l1gvg1b973bsgpzdi7klpgf05h2nc13gdmbb0lh13fsk8knr66i";
+    };
+    meta.homepage = "https://github.com/andreyorst/kaktree/";
+  };
+
   luar = buildKakounePluginFrom2Nix {
     pname = "luar";
     version = "2021-02-11";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index ac07d09418d6..b37b00069bf7 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -3,6 +3,7 @@ alexherbo2/replace-mode.kak
 alexherbo2/sleuth.kak
 alexherbo2/snippets.kak
 andreyorst/fzf.kak
+andreyorst/kaktree
 andreyorst/powerline.kak
 andreyorst/smarttab.kak
 danr/kakoune-easymotion
