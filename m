From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: 5.16.0 -> 5.17.0
Date: Sun, 13 Dec 2026 01:29:57 +0000
Message-ID: <601628.patch.2fd35e80016c@nixpkgs.nixlore.dev>
In-Reply-To: <601628@nixpkgs.nixlore.dev>
References: <601628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601628/commits/2fd35e80016c22224b5b4d4200da32cdc113c0d0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/aws/aws-lc/releases/tag/v5.17.0
diff: https://github.com/aws/aws-lc/compare/v5.16.0...v5.17.0
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index dc75ed3cdb94..d3e4ad54eedd 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.16.0";
+  version = "5.17.0";
 
   patches = [
     ./fix-dynamic-loading-test.patch
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RzaQpDHo4LGvOcV6DOmAJxuMZKyMA1FFHLT6QTSIHqU=";
+    hash = "sha256-zR9ngLoD2MKBBAqyY1HVCNLNDyFlrQhc3a3GfOaK8C0=";
   };
 
   outputs = [
