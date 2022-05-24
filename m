From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.aaron-bond.better-comments: init at 3.0.0
Date: Tue, 24 May 2022 14:14:43 +0000
Message-ID: <174276.patch.8172fd22bae5@nixpkgs.nixlore.dev>
In-Reply-To: <174276@nixpkgs.nixlore.dev>
References: <174276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174276/commits/8172fd22bae51d7007f95cc4fc21657eea0fb135
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index db018bfb67ef..f294e99d4166 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -55,6 +55,18 @@ let
         };
       };
 
+      aaron-bond.better-comments = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "aaron-bond";
+          name = "better-comments";
+          version = "3.0.0";
+          sha256 = "sha256-bosv8zfta3TCskgmTqPWlPFX2fPGvq+QdnE58EGpZ50=";
+        };
+        meta = {
+          license = lib.licenses.mit;
+        };
+      };
+
       alanz.vscode-hie-server = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "vscode-hie-server";
