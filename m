From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: 0.18.3 -> 0.18.4
Date: Sun, 13 Dec 2026 19:03:12 +0000
Message-ID: <601972.patch.34b58ad774fa@nixpkgs.nixlore.dev>
In-Reply-To: <601972@nixpkgs.nixlore.dev>
References: <601972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601972/commits/34b58ad774fa9b2e380f1c8902293dce49a2f42b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca8e0aafb36690c58f2a91327c334330f826feb7)
---
 pkgs/by-name/fr/frigate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 72b2c778776d..764d07d7a985 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -73,7 +73,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "frigate";
-  version = "0.18.3";
+  version = "0.18.4";
   pyproject = false;
 
   src = fetchFromGitHub {
@@ -81,7 +81,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "blakeblackshear";
     repo = "frigate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HhxfY3tg15lK2AEisqLJzJtENa2ijKMBuqgArRzZ7f8=";
+    hash = "sha256-SqYkDfjFG3YwQHDnh1Xyg5EwP7Nbg1x0IqPYxtZRvuw=";
   };
 
   patches = [
