From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.strawberry-graphql: 0.176.0 -> 0.176.3
Date: Fri, 05 May 2023 21:02:02 +0000
Message-ID: <230192.patch.3873925dbf14@nixpkgs.nixlore.dev>
In-Reply-To: <230192@nixpkgs.nixlore.dev>
References: <230192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230192/commits/3873925dbf14a4fc3d97924e7cb783e8377fe2bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/strawberry-graphql/strawberry/blob/0.176.3/CHANGELOG.md
---
 .../python-modules/strawberry-graphql/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 6f4dfd7689f7..cb21c2993107 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -26,6 +26,7 @@
 , pytest-django
 , pytest-emoji
 , pytest-flask
+, pytest-mock
 , pytest-snapshot
 , pytestCheckHook
 , python-dateutil
@@ -41,7 +42,7 @@
 
 buildPythonPackage rec {
   pname = "strawberry-graphql";
-  version = "0.176.0";
+  version = "0.176.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -50,7 +51,7 @@ buildPythonPackage rec {
     owner = "strawberry-graphql";
     repo = "strawberry";
     rev = "refs/tags/${version}";
-    hash = "sha256-e61wLFqc3HLCWUiVW3Gzbay1Oi8b7HsLT3+jPnbA4YY=";
+    hash = "sha256-O57gCJiLlR3k45V6cRNd9AHo9EGoWd7WRMmnV/8xFyQ=";
   };
 
   patches = [
@@ -149,6 +150,7 @@ buildPythonPackage rec {
     mypy
     pytest-asyncio
     pytest-emoji
+    pytest-mock
     pytest-snapshot
     pytestCheckHook
     sanic-testing
