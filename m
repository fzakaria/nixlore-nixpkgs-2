From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] kakounePlugins.snippets-kak: init at 2021-02-23
Date: Tue, 30 Mar 2021 20:28:28 +0000
Message-ID: <118109.patch.817355e9ce89@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109/commits/817355e9ce898c344d0ac86019b500775d0f077a
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/kakoune/plugins/generated.nix            | 12 ++++++++++++
 .../editors/kakoune/plugins/kakoune-plugin-names     |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
index c1e923556c5f..6eb2fcd31189 100644
--- a/pkgs/applications/editors/kakoune/plugins/generated.nix
+++ b/pkgs/applications/editors/kakoune/plugins/generated.nix
@@ -243,6 +243,18 @@ let
     meta.homepage = "https://github.com/andreyorst/smarttab.kak/";
   };
 
+  snippets-kak = buildKakounePluginFrom2Nix {
+    pname = "snippets-kak";
+    version = "2021-02-23";
+    src = fetchFromGitHub {
+      owner = "alexherbo2";
+      repo = "snippets.kak";
+      rev = "3cde27f99605e6c680f4e60c2779ef3d2b77cadd";
+      sha256 = "0z55v5bvhqgzvn9qcaxlylhigi72y2jpr56zqmbp98rgsy542fps";
+    };
+    meta.homepage = "https://github.com/alexherbo2/snippets.kak/";
+  };
+
   tabs-kak = buildKakounePluginFrom2Nix {
     pname = "tabs-kak";
     version = "2021-02-16";
diff --git a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
index 081d6b05fa1b..6b2646b85131 100644
--- a/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
+++ b/pkgs/applications/editors/kakoune/plugins/kakoune-plugin-names
@@ -1,6 +1,7 @@
 alexherbo2/auto-pairs.kak
 alexherbo2/replace-mode.kak
 alexherbo2/sleuth.kak
+alexherbo2/snippets.kak
 andreyorst/fzf.kak
 andreyorst/powerline.kak
 andreyorst/smarttab.kak
