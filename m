From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.mikestead.dotenv: Add dotenv extension
Date: Thu, 07 Jan 2021 14:41:14 +0000
Message-ID: <108679.patch.ef25ffd59fdc@nixpkgs.nixlore.dev>
In-Reply-To: <108679@nixpkgs.nixlore.dev>
References: <108679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108679/commits/ef25ffd59fdcc0b19462c009b82dbfb63748201a
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 4c6446436585..d800ee46843d 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -154,6 +154,18 @@ let
           license = stdenv.lib.licenses.bsd3;
         };
       };
+      
+      mikestead.dotenv = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "dotenv";
+          publisher = "mikestead";
+          version = "1.0.1";
+          sha256 = "sha256-dieCzNOIcZiTGu4Mv5zYlG7jLhaEsJR05qbzzzQ7RWc=";
+        };
+        meta = {
+          license = stdenv.lib.licenses.mit;
+        };
+      };
 
       mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
