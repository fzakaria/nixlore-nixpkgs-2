From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] Revert "nodejs_18: fix eval"
Date: Thu, 25 Aug 2022 11:53:34 +0000
Message-ID: <188284.patch.262d3eba50c0@nixpkgs.nixlore.dev>
In-Reply-To: <188284@nixpkgs.nixlore.dev>
References: <188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188284/commits/262d3eba50c03d7b65c8a220ba3b51bec3c0f650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 64d5ca085a8cfb55b9c9780642e79a4020ec717c.
---
 pkgs/development/web/nodejs/v18.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 2bcf9aac950c..dd6028edcaa9 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,4 +1,4 @@
-{ callPackage, python3, fetchpatch, enableNpm ? true, ... }:
+{ callPackage, python3, fetchpatch, enableNpm ? true }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
