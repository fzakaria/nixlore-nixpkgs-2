From: "Devin Singh" <drsingh2518@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kakounePlugins: init smarttab 2021-02-24
Date: Sat, 03 Jul 2021 13:25:07 +0000
Message-ID: <129132.patch.f441c4433edf@nixpkgs.nixlore.dev>
In-Reply-To: <129132@nixpkgs.nixlore.dev>
References: <129132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129132/commits/f441c4433edfda9a197f855255cebc8972d4592c
X-GitHub-Login: devins2518
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index 609430fa6fd4..e706a23175ba 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -183,6 +183,18 @@ let
     meta.homepage = "https://github.com/kakounedotcom/prelude.kak/";
   };
 
+  smarttab-kak = buildKakounePluginFrom2Nix {
+    pname = "smarttab-kak";
+    version = "2021-02-24";
+    src = fetchFromGitHub {
+      owner = "andreyorst";
+      repo = "smarttab.kak";
+      rev = "1dd3f33c4f65da5c13aee5d44b2e77399595830f";
+      sha256 = "0g49k47ggppng95nwanv2rqmcfsjsgy3z1764wrl5b49h9wifhg2";
+    };
+    meta.homepage = "https://github.com/andreyorst/smarttab.kak/";
+  };
+
   tabs-kak = buildKakounePluginFrom2Nix {
     pname = "tabs-kak";
     version = "2021-04-14";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 2c44f371dd61..9d291e677104 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -1,5 +1,6 @@
 andreyorst/fzf.kak
 andreyorst/powerline.kak
+andreyorst/smarttab.kak
 basbebe/pandoc.kak
 danr/kakoune-easymotion
 Delapouite/kakoune-buffers
