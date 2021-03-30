From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] kakounePlugins.kakoune-colors: init at 2020-09-03
Date: Tue, 30 Mar 2021 20:28:26 +0000
Message-ID: <118109.patch.64e8228924b4@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/64e8228924b4cbe5831afd56fb79c0ede56b60b7
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 641a476948e2..e18039e2e9ef 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -75,6 +75,18 @@ let
     meta.homepage = "https://github.com/Delapouite/kakoune-buffers/";
   };
 
+  kakoune-colors = buildKakounePluginFrom2Nix {
+    pname = "kakoune-colors";
+    version = "2020-09-03";
+    src = fetchFromGitHub {
+      owner = "Delapouite";
+      repo = "kakoune-colors";
+      rev = "f506944c9d0149cec59582ad048ce08f8e965ac2";
+      sha256 = "1vrzm2klbrdhxv4q5lx8xjzw2xbnyfr0gkqzfz65qplycm2j37kp";
+    };
+    meta.homepage = "https://github.com/Delapouite/kakoune-colors/";
+  };
+
   kakoune-easymotion = buildKakounePluginFrom2Nix {
     pname = "kakoune-easymotion";
     version = "2020-03-09";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 5e55620c11cc..8612d8e8e03a 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -6,6 +6,7 @@ andreyorst/powerline.kak
 andreyorst/smarttab.kak
 danr/kakoune-easymotion
 Delapouite/kakoune-buffers
+Delapouite/kakoune-colors
 Delapouite/kakoune-registers
 enricozb/tabs.kak@main
 greenfork/active-window.kak
