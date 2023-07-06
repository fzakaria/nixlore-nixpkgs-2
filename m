From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] vimPlugins.nvim-coverage: 2023-07-09 -> 2023-05-26
Date: Thu, 06 Jul 2023 07:39:15 +0000
Message-ID: <241834.patch.53c66b42c571@nixpkgs.nixlore.dev>
In-Reply-To: <241834@nixpkgs.nixlore.dev>
References: <241834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241834/commits/53c66b42c5714f97125e9fe670c91151ab5193ee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a recent update introduced a duplicate tag which caused the build to fail
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 51b3b9209692..718ea55aaa62 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -6623,12 +6623,12 @@ final: prev:
 
   nvim-coverage = buildVimPluginFrom2Nix {
     pname = "nvim-coverage";
-    version = "2023-07-09";
+    version = "2023-05-26";
     src = fetchFromGitHub {
       owner = "andythigpen";
       repo = "nvim-coverage";
-      rev = "55f2ed78a2f6b5a93faed18ff2bc1bd707ef336c";
-      sha256 = "1dnjfnm31xc9wg6qlj4nk4fn642jzdqjzqm61qymiy8fi2zc66bm";
+      rev = "8fcc71e01e93f305e334b59f902e545a70d0050f";
+      sha256 = "0d62vpbf03pbq4rs4yxywnn7j9wb90bahv1cx2wm5w4q6jgdgpk3";
     };
     meta.homepage = "https://github.com/andythigpen/nvim-coverage/";
   };
