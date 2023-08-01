From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3.pkgs.lc7001: add and clean up build dependencies
Date: Tue, 01 Aug 2023 09:34:19 +0000
Message-ID: <246529.patch.ca951e08ddff@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/ca951e08ddff26dc74b145a8fd99d8c393dc1b79
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lc7001/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lc7001/default.nix b/pkgs/development/python-modules/lc7001/default.nix
index 6e0f565bdc98..72aa2a4de5f6 100644
--- a/pkgs/development/python-modules/lc7001/default.nix
+++ b/pkgs/development/python-modules/lc7001/default.nix
@@ -3,8 +3,8 @@
 , cryptography
 , fetchPypi
 , pythonOlder
-, poetry-core
 , setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -20,8 +20,8 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    poetry-core
     setuptools
+    wheel
   ];
 
   propagatedBuildInputs = [
