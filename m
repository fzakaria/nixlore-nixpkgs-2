From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.jaraco-abode: 3.3.0 -> 4.0.0
Date: Thu, 23 Feb 2023 13:04:21 +0000
Message-ID: <217839.patch.d70c6e59093f@nixpkgs.nixlore.dev>
In-Reply-To: <217839@nixpkgs.nixlore.dev>
References: <217839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217839/commits/d70c6e59093f973b40bec05f3bde4d12d9bdc3e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.abode/compare/refs/tags/v3.3.0...v4.0.0

Changelog: https://github.com/jaraco/jaraco.abode/blob/v4.0.0/CHANGES.rst
---
 pkgs/development/python-modules/jaraco-abode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index e5f8cf0dc1e5..8d4fc6883d96 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "jaraco-abode";
-  version = "3.3.0";
+  version = "4.0.0";
 
   disabled = pythonOlder "3.7";
 
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "jaraco";
     repo = "jaraco.abode";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LnbWzIST+GMtdsHDKg67WWt9GmHUcSuGZ5Spei3nEio=";
+    hash = "sha256-7nOkJY0tvRcZpJ8XLNjYezmk38olcJdzmPk+CbV6Hkw=";
   };
 
   postPatch = ''
