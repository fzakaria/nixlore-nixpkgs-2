From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pylast: 5.1.0 -> 5.2.0
Date: Tue, 06 Jun 2023 20:47:01 +0000
Message-ID: <236348.patch.a19b27ce27b5@nixpkgs.nixlore.dev>
In-Reply-To: <236348@nixpkgs.nixlore.dev>
References: <236348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236348/commits/a19b27ce27b5deb4746cae60958dc6240284cef3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pylast/pylast/compare/refs/tags/5.1.0...5.2.0
---
 pkgs/development/python-modules/pylast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylast/default.nix b/pkgs/development/python-modules/pylast/default.nix
index b3314165bfaa..b3a2b3e66abd 100644
--- a/pkgs/development/python-modules/pylast/default.nix
+++ b/pkgs/development/python-modules/pylast/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pylast";
-  version = "5.1.0";
+  version = "5.2.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "pylast";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-LRZYLo9h7Z8WXemLgKR5qzAmtL4x/AQQJpta3e0WHcc=";
+    hash = "sha256-6yxsqruosSOJ5LeIBbvuEko4s9qU/ObNZiJD5YH/hvY=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
