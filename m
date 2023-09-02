From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.build: 0.10.0 -> 1.0.0
Date: Sat, 02 Sep 2023 09:29:07 +0000
Message-ID: <252914.patch.bce01e01f078@nixpkgs.nixlore.dev>
In-Reply-To: <252914@nixpkgs.nixlore.dev>
References: <252914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252914/commits/bce01e01f0788d5079a4219b361353b96522095c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pypa/build/compare/refs/tags/0.10.0...1.0.0

Changelog: https://github.com/pypa/build/blob/1.0.0/CHANGELOG.rst
---
 pkgs/development/python-modules/build/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
index f86f47e2bd852..5e7194b707ed3 100644
--- a/pkgs/development/python-modules/build/default.nix
+++ b/pkgs/development/python-modules/build/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "build";
-  version = "0.10.0";
+  version = "1.0.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pypa";
     repo = pname;
-    rev = version;
-    hash = "sha256-kXFrfTb7+68EV+gSENL81IFSR+ue7Fl6R2gsuFFBJhI=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ZFvS/46d7xLQ0E01crGlcAa8S2LflRXjKhhp3XTD/ZE=";
   };
 
   nativeBuildInputs = [
