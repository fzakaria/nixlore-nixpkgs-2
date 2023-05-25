From: "Hervy Qurrotul Ainur Rozi" <hervyqa@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: init at 1.85.0
Date: Thu, 25 May 2023 14:59:59 +0000
Message-ID: <234009.patch.032f262315df@nixpkgs.nixlore.dev>
In-Reply-To: <234009@nixpkgs.nixlore.dev>
References: <234009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234009/commits/032f262315dfdc253f490ad13f9d369d4d278ea8
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f356047b7489..a177486a0ffa 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2451,6 +2451,23 @@ let
         };
       };
 
+      quarto.quarto = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "quarto";
+          publisher = "quarto";
+          version = "1.85.0";
+          sha246 = "sha256-VnEqqS/2eQxdvq1DzOylNpb3fo2lmAcBJ8BxDj1JArs=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
+          description = "Extension for the Quarto scientific and technical publishing system";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=quarto.quarto";
+          homepage = "https://github.com/quarto-dev/quarto/tree/main/apps/vscode";
+          license = lib.licenses.agpl3Only;
+          maintainers = [ lib.maintainers.hervyqa ];
+        };
+      };
+
       rebornix.ruby = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ruby";
