From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.environs: 15.2.0 -> 15.3.0
Date: Sun, 13 Dec 2026 12:14:29 +0000
Message-ID: <601821.patch.fa9ef0c7ba16@nixpkgs.nixlore.dev>
In-Reply-To: <601821@nixpkgs.nixlore.dev>
References: <601821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601821/commits/fa9ef0c7ba163500d0597ed125b42441e2117fde
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sloria/environs/compare/15.2.0...15.3.0

Changelog: https://github.com/sloria/environs/blob/15.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/environs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/environs/default.nix b/pkgs/development/python-modules/environs/default.nix
index 6e809988caee..36be7f387ade 100644
--- a/pkgs/development/python-modules/environs/default.nix
+++ b/pkgs/development/python-modules/environs/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "environs";
-  version = "15.2.0";
+  version = "15.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sloria";
     repo = "environs";
     tag = finalAttrs.version;
-    hash = "sha256-PrUPWifWYKVtQ7izRg5D+RYf8YCHCCCRtTNNdz3CzMc=";
+    hash = "sha256-uh3UPzdxHjhXpw0frpQZ8RURu0t4xqoEfM59FIQUrcY=";
   };
 
   build-system = [ flit-core ];
