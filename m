From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] vscode-extensions.msjsdiag.debugger-for-chrome: remove
Date: Mon, 27 Mar 2023 19:36:33 +0000
Message-ID: <223434.patch.e8888cfda14e@nixpkgs.nixlore.dev>
In-Reply-To: <223434@nixpkgs.nixlore.dev>
References: <223434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223434/commits/e8888cfda14e16c649cd6ab27d50df21c2c7f25a
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension is deprecated as VSCode now has its own debugger that
covers the same functionality. See also:
https://marketplace.visualstudio.com/items?itemName=msjsdiag.debugger-for-chrome
---
 .../editors/vscode/extensions/default.nix            | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 555faf7ec9a7..ece4db7e9b12 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2076,18 +2076,6 @@ let
 
       ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare.vsliveshare { };
 
-      msjsdiag.debugger-for-chrome = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "debugger-for-chrome";
-          publisher = "msjsdiag";
-          version = "4.12.11";
-          sha256 = "sha256-9i3TgCFThnFF5ccwzS4ATj5c2Xoe/4tDFGv75jJxeQ4=";
-        };
-        meta = {
-          license = lib.licenses.mit;
-        };
-      };
-
       mskelton.one-dark-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "one-dark-theme";
