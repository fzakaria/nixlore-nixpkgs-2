From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.zeroconf: 0.110.0 -> 0.111.0
Date: Thu, 14 Sep 2023 20:14:27 +0000
Message-ID: <255177.patch.d7adac9b2ad5@nixpkgs.nixlore.dev>
In-Reply-To: <255177@nixpkgs.nixlore.dev>
References: <255177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255177/commits/d7adac9b2ad55adda901432356791db8126572d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.110.0...0.111.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.111.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 2290c857ecd3..828823f1df7c 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.110.0";
+  version = "0.111.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-Zqlxhd5dWL5fs0cGUVWcOJ3j1Quiny66i2VhNP/i5Yk=";
+    hash = "sha256-icyZYMiHUYA2N6I0ZJeq6r6tFSLbzCGu/NBHAXzv5BU=";
   };
 
   nativeBuildInputs = [
