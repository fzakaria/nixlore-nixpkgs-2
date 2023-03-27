From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] vscode-extensions.coenraads.bracket-pair-colorizer-2: remove
Date: Mon, 27 Mar 2023 19:36:31 +0000
Message-ID: <223434.patch.9c73895c06e4@nixpkgs.nixlore.dev>
In-Reply-To: <223434@nixpkgs.nixlore.dev>
References: <223434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223434/commits/9c73895c06e460c4beaa9578e3a9136f737abfd8
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension is deprecated as its functionality is now a native feature
of VSCode. See also:
https://marketplace.visualstudio.com/items?itemName=CoenraadS.bracket-pair-colorizer-2
---
 .../editors/vscode/extensions/default.nix            | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4c56d43c653b..1471c0a616e6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -634,18 +634,6 @@ let
         };
       };
 
-      coenraads.bracket-pair-colorizer-2 = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "bracket-pair-colorizer-2";
-          publisher = "CoenraadS";
-          version = "0.2.2";
-          sha256 = "0zcbs7h801agfs2cggk1cz8m8j0i2ypmgznkgw17lcx3zisll9ad";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
       colejcummins.llvm-syntax-highlighting = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "llvm-syntax-highlighting";
