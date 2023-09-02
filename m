From: "stoopkidddd" <mattdemichele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.kanagawa: init at 1.5.1
Date: Sat, 02 Sep 2023 05:40:12 +0000
Message-ID: <252882.patch.f72b171968c8@nixpkgs.nixlore.dev>
In-Reply-To: <252882@nixpkgs.nixlore.dev>
References: <252882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252882/commits/f72b171968c83067bae244525d828c03bdf8ce5b
X-GitHub-Login: stoopkidddd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix         | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca30413..f677293a55f1e 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2864,6 +2864,21 @@ let
         };
       };
 
+      qufiwefefwoyn.kanagawa = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "Kanagawa";
+          publisher = "qufiwefefwoyn";
+          version = "1.5.1";
+          sha256 = "sha256-fRsrlk25fTr9pL9prJRJ9BJ5HWc1pRRXL5nYCn/tsV4=";
+        };
+        meta = {
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=qufiwefefwoyn.kanagawa";
+          description = "Port of the Kanagawa.nvim - dark theme inspired by the colors of the famous painting by Katsushika Hokusai.";
+          homepage = "https://github.com/barklan/kanagawa.vscode";
+          license = lib.licenses.mit;
+        };
+      };
+
       rebornix.ruby = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ruby";
