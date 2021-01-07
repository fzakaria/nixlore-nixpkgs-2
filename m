From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.mikestead.dotenv: Fix unnecessary prefix
Date: Thu, 07 Jan 2021 14:41:16 +0000
Message-ID: <108679.patch.eee253f7d07c@nixpkgs.nixlore.dev>
In-Reply-To: <108679@nixpkgs.nixlore.dev>
References: <108679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108679/commits/eee253f7d07caf3f080cd9271eb86f1f9d62dd77
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 0e28ff46c3a0..b5a4929493ad 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -155,7 +155,7 @@ let
         };
       };
 
-      mikestead.dotenv = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+      mikestead.dotenv = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "dotenv";
           publisher = "mikestead";
