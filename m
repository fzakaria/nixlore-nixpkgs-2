From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.dbaeumer.vscode-eslint: Init at 2.1.14
Date: Sat, 16 Jan 2021 14:14:18 +0000
Message-ID: <109534.patch.241b5959a06f@nixpkgs.nixlore.dev>
In-Reply-To: <109534@nixpkgs.nixlore.dev>
References: <109534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109534/commits/241b5959a06fe5b2dd93af71de0c54a7c20b1fb0
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index e2f01531c50f..69cecfe65595 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -127,6 +127,18 @@ let
           license = licenses.mit;
         };
       };
+      
+      dbaeumer.vscode-eslint = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "vscode-eslint";
+          publisher = "dbaeumer";
+          version = "2.1.14";
+          sha256 = "sha256-bVGmp871yu1Llr3uJ+CCosDsrxJtD4b1+CR+omMUfIQ=";
+        };
+        meta = {
+          license = stdenv.lib.licenses.mit;
+        };
+      };
 
       dhall.dhall-lang = buildVscodeMarketplaceExtension {
         mktplcRef = {
