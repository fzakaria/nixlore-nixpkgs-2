From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extension-DigitalAssetHoldingsLLC-ghcide: init at 0.0.2
Date: Sat, 27 Jun 2020 18:50:18 +0000
Message-ID: <91684.patch.239f970eb925@nixpkgs.nixlore.dev>
In-Reply-To: <91684@nixpkgs.nixlore.dev>
References: <91684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91684/commits/239f970eb925e352147488821eb8df2024b3ea3c
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index cb145ade054c..36f3b0d652df 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -12,6 +12,18 @@ in
 #
 {
 
+  DigitalAssetHoldingsLLC.ghcide = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "ghcide";
+      publisher = "DigitalAssetHoldingsLLC";
+      version = "0.0.2";
+      sha256 = "02gla0g11qcgd6sjvkiazzk3fq104b38skqrs6hvxcv2fzvm9zwf";
+    };
+    meta = {
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
+
   alanz.vscode-hie-server = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "vscode-hie-server";
