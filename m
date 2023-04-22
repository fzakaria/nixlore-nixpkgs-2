From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] vscode-extension.spellright: init at 3.0.112
Date: Sat, 22 Apr 2023 10:20:46 +0000
Message-ID: <227581.patch.782769d64ea6@nixpkgs.nixlore.dev>
In-Reply-To: <227581@nixpkgs.nixlore.dev>
References: <227581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227581/commits/782769d64ea6527a2a2186136062b256e162fb0d
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 45a69a7dce32..d0620f1efe10 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -412,6 +412,18 @@ let
         };
       };
 
+      ban.spellright = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "ban";
+          name = "spellright";
+          version = "3.0.112";
+          sha256 = "sha256-79Yg4I0OkfG7PaDYnTA8HK8jrSxre4FGriq0Baiq7wA=";
+        };
+        meta = {
+          license = lib.licenses.mit;
+        };
+      };
+
       bbenoist.nix = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "Nix";
