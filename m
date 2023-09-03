From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.antfu.iconify: init at 0.7.0
Date: Sun, 03 Sep 2023 13:38:11 +0000
Message-ID: <253130.patch.76ed00bf5727@nixpkgs.nixlore.dev>
In-Reply-To: <253130@nixpkgs.nixlore.dev>
References: <253130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253130/commits/76ed00bf572726941b95f36b1b2528b71809b889
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..f30e50fbd0c72 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -186,6 +186,20 @@ let
         };
       };
 
+      antfu.iconify = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "iconify";
+          publisher = "antfu";
+          version = "0.7.0";
+          sha256 = "sha256-BTV1zkFQ06w+XokMaI3lh8jZZMlgMYt1tmHkLTTJC+0=";
+        };
+        meta = {
+          description = "Intelligent Iconify previewing and searching for VS Code";
+          homepage = "https://github.com/antfu/vscode-iconify";
+          license = lib.licenses.mit;
+        };
+      };
+
       antfu.icons-carbon = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "icons-carbon";
