From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocontextvars: Remove sqlalchemy dependency
Date: Fri, 17 Mar 2023 20:39:51 +0000
Message-ID: <221720.patch.00cd62b7fc85@nixpkgs.nixlore.dev>
In-Reply-To: <221720@nixpkgs.nixlore.dev>
References: <221720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221720/commits/00cd62b7fc851ad1df607a95883381a085a1471e
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream project declares no such dependency nor is there any evidence it is
required.
---
 pkgs/development/python-modules/aiocontextvars/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiocontextvars/default.nix b/pkgs/development/python-modules/aiocontextvars/default.nix
index 256a69338e1b..09eb8b0dbcff 100644
--- a/pkgs/development/python-modules/aiocontextvars/default.nix
+++ b/pkgs/development/python-modules/aiocontextvars/default.nix
@@ -4,7 +4,6 @@
 , pytest-runner
 , pytestCheckHook
 , pytest-asyncio
-, sqlalchemy
 , isPy27
 }:
 
@@ -25,10 +24,6 @@ buildPythonPackage rec {
     pytest-runner
   ];
 
-  propagatedBuildInputs = [
-    sqlalchemy
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
