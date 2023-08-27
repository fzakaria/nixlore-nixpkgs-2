From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.mechanicalsoup: 1.2.0 -> 1.3.0
Date: Sun, 27 Aug 2023 10:58:45 +0000
Message-ID: <251765.patch.ac25a614fcf6@nixpkgs.nixlore.dev>
In-Reply-To: <251765@nixpkgs.nixlore.dev>
References: <251765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251765/commits/ac25a614fcf67008ca21c3fa1922ea49ca2613ae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MechanicalSoup/MechanicalSoup/compare/refs/tags/v1.2.0...v1.3.0

Changelog: https://github.com/MechanicalSoup/MechanicalSoup/releases/tag/v1.3.0

Fixes CVE-2023-34457 (https://github.com/MechanicalSoup/MechanicalSoup/security/advisories/GHSA-x456-3ccm-m6j4)

(cherry picked from commit 222778d599a542fa74efe8bd349da06b351e8f69)
---
 pkgs/development/python-modules/mechanicalsoup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mechanicalsoup/default.nix b/pkgs/development/python-modules/mechanicalsoup/default.nix
index f7200addb21fe..114efb9e0c82d 100644
--- a/pkgs/development/python-modules/mechanicalsoup/default.nix
+++ b/pkgs/development/python-modules/mechanicalsoup/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "mechanicalsoup";
-  version = "1.2.0";
+  version = "1.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "MechanicalSoup";
     repo = "MechanicalSoup";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Q5oDAgAZYYUYqjDByXNXFNVKmRyjzIGVE4LN9j8vk4c=";
+    hash = "sha256-iZ2nwBxikf0cTTlxzcGvHJim4N6ZEqIhlK7t1WAYdms=";
   };
 
   postPatch = ''
