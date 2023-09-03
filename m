From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yoavbls.pretty-ts-errors: init at 0.5.1
Date: Sun, 03 Sep 2023 13:27:51 +0000
Message-ID: <253128.patch.1c2991cbafd6@nixpkgs.nixlore.dev>
In-Reply-To: <253128@nixpkgs.nixlore.dev>
References: <253128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253128/commits/1c2991cbafd606e663b629c7396a2c03cd4c7d2d
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..dc3caae97490a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3830,6 +3830,20 @@ let
         };
       };
 
+      yoavbls.pretty-ts-errors = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "pretty-ts-errors";
+          publisher = "yoavbls";
+          version = "0.5.1";
+          sha256 = "sha256-qoFzlznuMP2MLpP5pKvE5miCO8oVqfH4JZMqhgoxYEk=";
+        };
+        meta = {
+          description = "Make TypeScript errors prettier and more human-readable in VSCode";
+          homepage = "https://github.com/yoavbls/pretty-ts-errors";
+          license = lib.licenses.mit;
+        };
+      };
+
       yzhang.dictionary-completion = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "yzhang";
