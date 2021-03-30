From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] kakounePlugins.kakoune-surround: init at 2018-09-17
Date: Tue, 30 Mar 2021 20:28:27 +0000
Message-ID: <118109.patch.7702f9c3ff86@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/7702f9c3ff86f4bc9aa37e7ddb2b1da8f172af1a
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index e18039e2e9ef..c1e923556c5f 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -147,6 +147,18 @@ let
     meta.homepage = "https://github.com/Delapouite/kakoune-registers/";
   };
 
+  kakoune-surround = buildKakounePluginFrom2Nix {
+    pname = "kakoune-surround";
+    version = "2018-09-17";
+    src = fetchFromGitHub {
+      owner = "h-youhei";
+      repo = "kakoune-surround";
+      rev = "efe74c6f434d1e30eff70d4b0d737f55bf6c5022";
+      sha256 = "09fd7qhlsazf4bcl3z7xh9z0fklw69c5j32hminphihq74qrry6h";
+    };
+    meta.homepage = "https://github.com/h-youhei/kakoune-surround/";
+  };
+
   kakoune-vertical-selection = buildKakounePluginFrom2Nix {
     pname = "kakoune-vertical-selection";
     version = "2019-04-11";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 8612d8e8e03a..081d6b05fa1b 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -10,6 +10,7 @@ Delapouite/kakoune-colors
 Delapouite/kakoune-registers
 enricozb/tabs.kak@main
 greenfork/active-window.kak
+h-youhei/kakoune-surround
 kakoune-editor/kakoune-extra-filetypes
 kakounedotcom/connect.kak
 kakounedotcom/prelude.kak
