From: "Kaleb Pace" <kaleb.pace@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.kalebpace.balena-vscode: init at 0.1.3
Date: Fri, 17 Mar 2023 21:38:42 +0000
Message-ID: <221727.patch.7d718ba1662a@nixpkgs.nixlore.dev>
In-Reply-To: <221727@nixpkgs.nixlore.dev>
References: <221727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221727/commits/7d718ba1662ad881c63d05bc37884693b0c76860
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3a320a5452a4..a59691718141 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1632,6 +1632,23 @@ let
         };
       };
 
+      kalebpace.balena-vscode = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "balena-vscode";
+          publisher = "kalebpace";
+          version = "0.1.3";
+          sha256 = "sha256-CecEv19nEtnMe0KlCMNBM9ZAjbAVgPNUcZ6cBxHw44M=";
+        };
+        meta = with lib; {
+          changelog = "https://marketplace.visualstudio.com/items/kalebpace.balena-vscode/changelog";
+          description = "VS Code extension for integration with Balena";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=kalebpace.balena-vscode";
+          homepage = "https://github.com/balena-vscode/balena-vscode";
+          license = licenses.mit;
+          maintainers = with maintainers; [ kalebpace ];
+        };
+      };
+
       kamadorueda.alejandra = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "alejandra";
