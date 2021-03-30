From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] kakounePlugins.luar: init at 2021-02-11
Date: Tue, 30 Mar 2021 20:28:29 +0000
Message-ID: <118109.patch.94091c0c8c34@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/94091c0c8c3402d7a8b6c66cdb6a17eb57c7321d
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 6eb2fcd31189..dcc4c4876a26 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -171,6 +171,18 @@ let
     meta.homepage = "https://github.com/occivink/kakoune-vertical-selection/";
   };
 
+  luar = buildKakounePluginFrom2Nix {
+    pname = "luar";
+    version = "2021-02-11";
+    src = fetchFromGitHub {
+      owner = "gustavo-hms";
+      repo = "luar";
+      rev = "7c74e7cac64aac58d15d399a0a7239f63e02b074";
+      sha256 = "1ymcxfig3w75dj848l73vffinirjy2yczvjrvinq2iqgrfaslp1a";
+    };
+    meta.homepage = "https://github.com/gustavo-hms/luar/";
+  };
+
   openscad-kak = buildKakounePluginFrom2Nix {
     pname = "openscad-kak";
     version = "2020-12-10";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 6b2646b85131..7c8cc15e742f 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -11,6 +11,7 @@ Delapouite/kakoune-colors
 Delapouite/kakoune-registers
 enricozb/tabs.kak@main
 greenfork/active-window.kak
+gustavo-hms/luar
 h-youhei/kakoune-surround
 kakoune-editor/kakoune-extra-filetypes
 kakounedotcom/connect.kak
