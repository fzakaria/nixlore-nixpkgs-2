From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.charset-normalizer: 3.0.1 -> 3.2.0
Date: Fri, 25 Aug 2023 21:34:08 +0000
Message-ID: <251453.patch.b21c0785fa57@nixpkgs.nixlore.dev>
In-Reply-To: <251453@nixpkgs.nixlore.dev>
References: <251453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251453/commits/b21c0785fa57fe18117cfc75f0f2bb47e7776961
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Ousret/charset_normalizer/compare/refs/tags/3.0.1...3.2.0

Changelog: https://github.com/Ousret/charset_normalizer/blob/3.2.0/CHANGELOG.md
---
 .../python-modules/charset-normalizer/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 4b3ff19f06906..db0f67bbecdc3 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -9,16 +9,16 @@
 
 buildPythonPackage rec {
   pname = "charset-normalizer";
-  version = "3.0.1";
+  version = "3.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Ousret";
     repo = "charset_normalizer";
     rev = "refs/tags/${version}";
-    hash = "sha256-2kXs6ZdemA6taV4aa9xBKLmhbSgpybjg3Z61EUFabrk=";
+    hash = "sha256-CfL5rlrwJs9453z+1xPUzs1B3OyjFBaU6klzY7gJCzA=";
   };
 
   postPatch = ''
