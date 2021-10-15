From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix
Date: Fri, 15 Oct 2021 14:52:51 +0000
Message-ID: <141772.patch.91b025199acc@nixpkgs.nixlore.dev>
In-Reply-To: <141772@nixpkgs.nixlore.dev>
References: <141772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141772/commits/91b025199acc2207611d197a9a644caba9d1e0b2
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix b/pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix
index 6d633458c46c..6be5e225fa38 100644
--- a/pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix
+++ b/pkgs/misc/vscode-extensions/ms-toolsai-jupyter/default.nix
@@ -3,7 +3,6 @@
 let
   inherit (vscode-utils) buildVscodeMarketplaceExtension;
 
-
 in buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "jupyter";
