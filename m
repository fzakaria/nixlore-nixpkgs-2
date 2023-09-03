From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.dprint.dprint: init at 0.15.0
Date: Sun, 03 Sep 2023 11:10:01 +0000
Message-ID: <253096.patch.790edfd8b9b7@nixpkgs.nixlore.dev>
In-Reply-To: <253096@nixpkgs.nixlore.dev>
References: <253096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253096/commits/790edfd8b9b76c73b1c612ded7c7a95c59b7edbb
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..35274120ccf41 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1137,6 +1137,20 @@ let
         };
       };
 
+      dprint.dprint = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "dprint";
+          publisher = "dprint";
+          version = "0.15.0";
+          sha256 = "sha256-MXosaLZL3uSpMl4slOuFWy1iKZqs/TJ5cDVOtfgVoBo=";
+        };
+        meta = {
+          description = "Formats code in VSCode using dprint.";
+          homepage = "https://github.com/dprint/dprint-vscode";
+          license = lib.licenses.mit;
+        };
+      };
+
       dracula-theme.theme-dracula = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "theme-dracula";
