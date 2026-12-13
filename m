From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhdl-ls: 0.88.0 -> 0.89.0
Date: Sun, 13 Dec 2026 12:50:38 +0000
Message-ID: <601837.patch.c60925213bef@nixpkgs.nixlore.dev>
In-Reply-To: <601837@nixpkgs.nixlore.dev>
References: <601837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601837/commits/c60925213befbaaef4423cac14a5f4c6a9132013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213125038.5EzEjRJ87yWGTf_CbQsxkGPUNpflsTSKLgJBwe2yBAM@z>

---
 pkgs/by-name/vh/vhdl-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vh/vhdl-ls/package.nix b/pkgs/by-name/vh/vhdl-ls/package.nix
index f2868892230b..ada101bb5d7c 100644
--- a/pkgs/by-name/vh/vhdl-ls/package.nix
+++ b/pkgs/by-name/vh/vhdl-ls/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vhdl-ls";
-  version = "0.88.0";
+  version = "0.89.0";
 
   src = fetchFromGitHub {
     owner = "VHDL-LS";
     repo = "rust_hdl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ebDt3QGXEcyEreCeIw7oejDyXJtNZhxst8CSgsafjpg=";
+    hash = "sha256-CoHt4hSqWi/U2g2EmO2YMrDXNI51aM3F3pnvq5SDd3g=";
   };
 
-  cargoHash = "sha256-zqwta8GUjAzU4GrP0eAHPGEIlRiCftAS6qG+wLoX7bQ=";
+  cargoHash = "sha256-fjK0tdIiAUdKFZRVMucHb9AaN99M6gd8OivqMoqz9Ds=";
 
   postPatch = ''
     substituteInPlace vhdl_lang/src/config.rs \
