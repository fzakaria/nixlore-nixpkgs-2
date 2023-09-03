From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.csstools.postcss: init at 1.0.9
Date: Sun, 03 Sep 2023 13:04:34 +0000
Message-ID: <253122.patch.85219ff50d04@nixpkgs.nixlore.dev>
In-Reply-To: <253122@nixpkgs.nixlore.dev>
References: <253122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253122/commits/85219ff50d04fde24c6b5eb9d59d4bf566d36a00
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..03ae675fc0d7c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -788,6 +788,20 @@ let
         };
       };
 
+      csstools.postcss = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "postcss";
+          publisher = "csstools";
+          version = "1.0.9";
+          sha256 = "sha256-5pGDKme46uT1/35WkTGL3n8ecc7wUBkHVId9VpT7c2U=";
+        };
+        meta = {
+          description = "Syntax highlighting for modern and experimental CSS in VSCode";
+          homepage = "https://github.com/csstools/postcss-language";
+          license = lib.licenses.cc0;
+        };
+      };
+
       w88975.code-translate = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "code-translate";
