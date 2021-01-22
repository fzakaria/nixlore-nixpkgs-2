From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.jpoissonnier.vscode-styled-components: Init at 1.4.1
Date: Fri, 22 Jan 2021 10:35:33 +0000
Message-ID: <110458.patch.6ee113404312@nixpkgs.nixlore.dev>
In-Reply-To: <110458@nixpkgs.nixlore.dev>
References: <110458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110458/commits/6ee113404312a71d5a07ef7a4498b235e3181b5d
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index c8c4e665a620..73105dda4fcc 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -343,7 +343,7 @@ let
         meta = {
           license = lib.licenses.mit;
         };
-      }
+      };
 
       justusadam.language-haskell = buildVscodeMarketplaceExtension {
         mktplcRef = {
