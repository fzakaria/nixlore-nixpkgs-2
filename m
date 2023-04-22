From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vscode-extension.comment-translate: init at 2.2.4
Date: Sat, 22 Apr 2023 10:20:50 +0000
Message-ID: <227581.patch.7f975dc416eb@nixpkgs.nixlore.dev>
In-Reply-To: <227581@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581/commits/7f975dc416eb83cf954ad2b5075e1ee62444455f
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index fb0cbad729d8..33fce1d87ced 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1313,6 +1313,8 @@ let
           description   = "Translate text right in your code";
           downloadPage  = "https://marketplace.visualstudio.com/items?itemName=funkyremi.vscode-google-translate";
           homepage      = "https://github.com/funkyremi/vscode-google-translate.git";
+          repositories  = "https://github.com/funkyremi/vscode-google-translate.git";
+          changelog     = "https://marketplace.visualstudio.com/items/funkyremi.vscode-google-translate/changelog";
           license       = lib.licenses.mit;
         };
       };
@@ -1571,6 +1573,23 @@ let
         };
       };
 
+      intellsmi.comment-translate = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "intellsmi";
+          name = "comment-translate";
+          version = "2.2.4";
+          sha256 = "sha256-g6mlScxv8opZuqgWtTJ3k0Yo7W7WzIkwB+8lWf6cMiU=";
+        };
+        meta = {
+          description = "This plugin uses the Google Translate API to translate comments for the VSCode programming language.";
+          homepage = "https://github.com/intellism/vscode-comment-translate/blob/HEAD/doc/README.md";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=intellsmi.comment-translate";
+          repositories = "https://github.com/intellism/vscode-comment-translate.git";
+          changelog = "https://marketplace.visualstudio.com/items/intellsmi.comment-translate/changelog";
+          license = lib.licenses.mit;
+        };
+      };
+      
       ionide.ionide-fsharp = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "Ionide-fsharp";
