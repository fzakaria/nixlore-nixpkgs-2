From: "victor" <25647735+ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/misc/vscode-extensions/default.nix
Date: Tue, 20 Jul 2021 17:51:42 +0000
Message-ID: <130832.patch.a8839932bd53@nixpkgs.nixlore.dev>
In-Reply-To: <130832@nixpkgs.nixlore.dev>
References: <130832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130832/commits/a8839932bd53ccc613f37afe92d71057295dc471
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 0def17665600..644acb4056e7 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -905,7 +905,7 @@ let
         };
       };
 
-      ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp {};
+      ms-dotnettools.csharp = callPackage ./ms-dotnettools-csharp { };
 
       ms-kubernetes-tools.vscode-kubernetes-tools = buildVscodeMarketplaceExtension {
         mktplcRef = {
