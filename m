From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.mikestead.dotenv: Fix trailing whitespace
Date: Thu, 07 Jan 2021 14:41:15 +0000
Message-ID: <108679.patch.d4ec035d6296@nixpkgs.nixlore.dev>
In-Reply-To: <108679@nixpkgs.nixlore.dev>
References: <108679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108679/commits/d4ec035d6296308d69c548d797e0908935066daa
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index d800ee46843d..0e28ff46c3a0 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -154,7 +154,7 @@ let
           license = stdenv.lib.licenses.bsd3;
         };
       };
-      
+
       mikestead.dotenv = pkgs.vscode-utils.buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "dotenv";
