From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expr: 1.18.1 -> 1.18.2
Date: Sat, 12 Dec 2026 22:22:26 +0000
Message-ID: <601552.patch.0145ba162a62@nixpkgs.nixlore.dev>
In-Reply-To: <601552@nixpkgs.nixlore.dev>
References: <601552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601552/commits/0145ba162a6229b27e5b0cba4756e3780424fc40
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd439cb386dac53e755f246ddbd454ec55147596)
---
 pkgs/by-name/ex/expr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/expr/package.nix b/pkgs/by-name/ex/expr/package.nix
index b300d720f012..527b7ddbfe23 100644
--- a/pkgs/by-name/ex/expr/package.nix
+++ b/pkgs/by-name/ex/expr/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "expr";
-  version = "1.18.1";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "expr-lang";
     repo = "expr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nwMtxTQoOAAAZMybppnqULyiCXf+YZ932K0qVlfFfbo=";
+    hash = "sha256-K1Ft6Q6yt9Pj4xNdxWRf6MFZ0DNLQsh2eqFSZfQH8yk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/repl";
 
-  vendorHash = "sha256-MeWCuQiVcT1Rb6jH3JOo6muMbctqligKFbrvc1p4pXk=";
+  vendorHash = "sha256-VqpiutVR1fEum5CkuUCyUWaT+Xy/XuU9/bIy94tLvV0=";
 
   ldflags = [
     "-s"
