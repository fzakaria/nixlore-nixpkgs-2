From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] kakounePlugins.plug-kak: init at 2021-03-06
Date: Tue, 30 Mar 2021 20:28:36 +0000
Message-ID: <118109.patch.158aff8be79b@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/158aff8be79b24dde9e1a6ebebce679357b64818
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index d46350aea8d8..6ebaffca7243 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -268,6 +268,18 @@ let
     meta.homepage = "https://github.com/mayjs/openscad.kak/";
   };
 
+  plug-kak = buildKakounePluginFrom2Nix {
+    pname = "plug-kak";
+    version = "2021-03-06";
+    src = fetchFromGitHub {
+      owner = "andreyorst";
+      repo = "plug.kak";
+      rev = "d2162d4deba8ec071148f35d666b7675243bcd6b";
+      sha256 = "06kz66m77c9sd8jb2x1wq4bki70a1xcmq1x4yh2fmrj7pwxdcqvy";
+    };
+    meta.homepage = "https://github.com/andreyorst/plug.kak/";
+  };
+
   powerline-kak = buildKakounePluginFrom2Nix {
     pname = "powerline-kak";
     version = "2021-02-25";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 75a9c269129c..46a010e46379 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -4,6 +4,7 @@ alexherbo2/sleuth.kak
 alexherbo2/snippets.kak
 andreyorst/fzf.kak
 andreyorst/kaktree
+andreyorst/plug.kak
 andreyorst/powerline.kak
 andreyorst/smarttab.kak
 danr/kakoune-easymotion
