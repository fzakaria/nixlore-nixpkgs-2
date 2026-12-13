From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shopify-cli: 5.0.1 -> 5.2.2
Date: Sun, 13 Dec 2026 13:17:40 +0000
Message-ID: <601849.patch.e452c07bbb58@nixpkgs.nixlore.dev>
In-Reply-To: <601849@nixpkgs.nixlore.dev>
References: <601849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601849/commits/e452c07bbb58f28971a3d77851f880b5d42bec81
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9772f11bf9b758067e334ddccd7d3dd2f79299d1)
---
 pkgs/by-name/sh/shopify-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shopify-cli/package.nix b/pkgs/by-name/sh/shopify-cli/package.nix
index 765a1bbdcbd1..63601537fc82 100644
--- a/pkgs/by-name/sh/shopify-cli/package.nix
+++ b/pkgs/by-name/sh/shopify-cli/package.nix
@@ -19,20 +19,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shopify";
-  version = "5.0.1";
+  version = "5.2.2";
 
   src = fetchFromGitHub {
     owner = "shopify";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-Rsj/Dd9ybvOG6KyfhRVt+5VxLhg6SDZTeJHRC5nvPV4=";
+    hash = "sha256-jsP4afl/gd55sPznks2N6lBC896vptbE1QMPf08MONQ=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-F1xFVJtJM+UltOJO/6GT2bn4DUquEBTyjMc3flkxgc8=";
+    hash = "sha256-WKshokYUsn9gr2x7GHMgD5LMUpvjFNcy3vua7qbzX9I=";
   };
 
   nativeBuildInputs = [
