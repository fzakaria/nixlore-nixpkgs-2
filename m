From: "Ofek Lev" <ofekmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Apply suggestions from code review
Date: Wed, 18 May 2022 02:50:59 +0000
Message-ID: <173450.patch.b50b15003b01@nixpkgs.nixlore.dev>
In-Reply-To: <173450@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450/commits/b50b15003b0183f0dc1fb6d36f661d51f7b8cc76
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/hatchling/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index f03962f8c534..8285fbabef05 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -15,7 +15,6 @@
 , build
 , python
 , requests
-, tomli
 , virtualenv
 }:
 
@@ -29,7 +28,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "d235a5fa8aff89e8d9d6d4033594aa4c3bc00ec5e31d3e80c153bfcf951b4f98";
+    sha256 = "d235a5fa8aff89e8d9d6d4033594aa4c3bc00ec5e31d3e80c153bfcf951b4f98";
   };
 
   # listed in backend/src/hatchling/ouroboros.py
@@ -56,7 +55,6 @@ buildPythonPackage {
     build
     packaging
     requests
-    tomli
     virtualenv
   ];
 
