From: "Michael Maclean" <michael@mgdm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.golang.Go: rename
Date: Sat, 13 Jun 2020 19:25:02 +0000
Message-ID: <90251.patch.36302c0b4156@nixpkgs.nixlore.dev>
In-Reply-To: <90251@nixpkgs.nixlore.dev>
References: <90251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90251/commits/36302c0b41563cecd1873853c0745062d87c4f4d
X-GitHub-Login: mgdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index cb145ade054c..b41956cc576f 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -108,12 +108,12 @@ in
     };
   };
 
-  ms-vscode.Go = buildVscodeMarketplaceExtension {
+  golang.Go = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "Go";
-      publisher = "ms-vscode";
-      version = "0.11.7";
-      sha256 = "1l6jjdfivw1pn9y4d4i7zf80ls1k1b0ap1d828ah57ad3bgmyqfi";
+      publisher = "golang";
+      version = "0.14.4";
+      sha256 = "1rid3vxm4j64kixlm65jibwgm4gimi9mry04lrgv0pa96q5ya4pi";
     };
     meta = {
       license = stdenv.lib.licenses.mit;
