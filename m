From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pyinsteon: 1.3.0 -> 1.3.2
Date: Tue, 24 Jan 2023 14:26:38 +0000
Message-ID: <212436.patch.8f1dd2d928fa@nixpkgs.nixlore.dev>
In-Reply-To: <212436@nixpkgs.nixlore.dev>
References: <212436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212436/commits/8f1dd2d928faddd2ba66d94ee3773c6184ef46b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyinsteon/pyinsteon/compare/refs/tags/1.3.0...1.3.2

Changelog: https://github.com/pyinsteon/pyinsteon/releases/tag/1.3.2
---
 pkgs/development/python-modules/pyinsteon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinsteon/default.nix b/pkgs/development/python-modules/pyinsteon/default.nix
index 913a7a17f7c3..580829090a70 100644
--- a/pkgs/development/python-modules/pyinsteon/default.nix
+++ b/pkgs/development/python-modules/pyinsteon/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pyinsteon";
-  version = "1.3.0";
+  version = "1.3.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-yxWogOcZV0ZvV0a61YF47nqei+LGwD/Xz4QqNeJQtFA=";
+    hash = "sha256-sLJ3pmaF/Fa0rAxA5YaNO9MHWEyRdkc/9WNkly4IPwQ=";
   };
 
   nativeBuildInputs = [
