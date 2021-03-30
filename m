From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] kakounePlugins.kakoune-text-objects: init at 2019-10-12
Date: Tue, 30 Mar 2021 20:28:35 +0000
Message-ID: <118109.patch.0323299e92b8@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/0323299e92b86c77b86903e2d512652d07048d0e
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 660e2995c621..d46350aea8d8 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -208,6 +208,18 @@ let
     meta.homepage = "https://github.com/h-youhei/kakoune-surround/";
   };
 
+  kakoune-text-objects = buildKakounePluginFrom2Nix {
+    pname = "kakoune-text-objects";
+    version = "2019-10-12";
+    src = fetchFromGitHub {
+      owner = "Delapouite";
+      repo = "kakoune-text-objects";
+      rev = "aacd554982ba9a7a77a788817bb8ee2e1b380ee7";
+      sha256 = "0qdzl0z32wgw6k4ssy598sdqk2jh13lwvczslzyg4x5d6z8jwhyf";
+    };
+    meta.homepage = "https://github.com/Delapouite/kakoune-text-objects/";
+  };
+
   kakoune-vertical-selection = buildKakounePluginFrom2Nix {
     pname = "kakoune-vertical-selection";
     version = "2019-04-11";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 7e60460925d9..75a9c269129c 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -11,6 +11,7 @@ Delapouite/kakoune-buffers
 Delapouite/kakoune-colors
 Delapouite/kakoune-palette
 Delapouite/kakoune-registers
+Delapouite/kakoune-text-objects
 enricozb/tabs.kak@main
 greenfork/active-window.kak
 gustavo-hms/luar
