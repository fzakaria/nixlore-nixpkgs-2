From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] kakounePlugins.kakoune-wiki: init at 2020-09-21
Date: Tue, 30 Mar 2021 20:28:40 +0000
Message-ID: <118109.patch.e5920f73965c@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/e5920f73965ce9fd69c93b9518281a3e8cb77040
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index f941e13cd692..d2bc8037ab5b 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -268,6 +268,18 @@ let
     meta.homepage = "https://github.com/occivink/kakoune-vertical-selection/";
   };
 
+  kakoune-wiki = buildKakounePluginFrom2Nix {
+    pname = "kakoune-wiki";
+    version = "2020-09-21";
+    src = fetchFromGitHub {
+      owner = "TeddyDD";
+      repo = "kakoune-wiki";
+      rev = "910734f3eeeddb0eb7f608b81704ca353e328704";
+      sha256 = "1j5k69sf1dvjv6d4z1189zp1lyi3nzk3yj5v7zz15r3xdpfqyfi8";
+    };
+    meta.homepage = "https://github.com/TeddyDD/kakoune-wiki/";
+  };
+
   kaktree = buildKakounePluginFrom2Nix {
     pname = "kaktree";
     version = "2021-02-26";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 67d7dbf01070..b342349623f6 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -30,4 +30,5 @@ occivink/kakoune-phantom-selection
 occivink/kakoune-snippets
 occivink/kakoune-sudo-write
 occivink/kakoune-vertical-selection
+TeddyDD/kakoune-wiki
 ul/kak-tree
