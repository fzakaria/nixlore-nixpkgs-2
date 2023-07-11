From: "jowi-dev" <joey8williams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add telekasten
Date: Tue, 11 Jul 2023 01:22:27 +0000
Message-ID: <242744.patch.8d4c1f8f1a6c@nixpkgs.nixlore.dev>
In-Reply-To: <242744@nixpkgs.nixlore.dev>
References: <242744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242744/commits/8d4c1f8f1a6c2a7ffc66c8e462aa09ad3b507200
X-GitHub-Login: jowi-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7d001f96b998..9ca83ff5564f 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9316,6 +9316,18 @@ final: prev:
     meta.homepage = "https://github.com/nvim-telescope/telescope-symbols.nvim/";
   };
 
+  telescope-telekasten-nvim = buildVimPluginsFrom2Nix {
+    pname = "telekasten.nvim";
+    version = "2023-07-10";
+    src = fetchFromGitHub {
+      owner = "renerocksai";
+      repo = "telekasten.nvim";
+      rev = "3f14aad233894cd49737e056b9a9195a55997ec8";
+      sha256 = "hGQ+Wykp7iiDlWfTDr/++TnKzLaA0Ms0L1NVG10/iQI=";
+    };
+    meta.homepage = "https://github.com/renerocksai/telekasten.nvim";
+  };
+
   telescope-ui-select-nvim = buildVimPluginFrom2Nix {
     pname = "telescope-ui-select.nvim";
     version = "2022-04-30";
