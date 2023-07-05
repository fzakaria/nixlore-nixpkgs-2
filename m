From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.html-sanitizer: 2.1 -> 2.2
Date: Wed, 05 Jul 2023 07:09:07 +0000
Message-ID: <241621.patch.d0a0ee19d5ca@nixpkgs.nixlore.dev>
In-Reply-To: <241621@nixpkgs.nixlore.dev>
References: <241621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241621/commits/d0a0ee19d5ca9f7c3c8e03753a606de575378541
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthiask/html-sanitizer/compare/refs/tags/2.1...2.2

Changelog: https://github.com/matthiask/html-sanitizer/blob/2.2/CHANGELOG.rst
---
 pkgs/development/python-modules/html-sanitizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index e5446d31a6a9..c640ee8a106d 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "html-sanitizer";
-  version = "2.1";
+  version = "2.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "matthiask";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-t9mwsieFwdRPkOcnOc66lau+S9naK6Ys79zgIv3+3qw=";
+    hash = "sha256-WU5wdTvCzYEw1eiuTLcFImvydzxWANfmDQCmEgyU9h4=";
   };
 
   nativeBuildInputs = [
