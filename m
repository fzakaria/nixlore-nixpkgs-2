From: "Ofek Lev" <ofekmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Apply suggestions from code review
Date: Wed, 18 May 2022 02:51:02 +0000
Message-ID: <173450.patch.a52d1f8d56e5@nixpkgs.nixlore.dev>
In-Reply-To: <173450@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450/commits/a52d1f8d56e57096157ddb0c31bd0dae652d7d99
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/hatchling/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 6882a98cf8aa..d2d212f5417f 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -9,7 +9,7 @@
 , packaging
 , pathspec
 , pluggy
-, tomli # < 3.11
+, tomli
 
 # tests
 , build
@@ -56,7 +56,6 @@ buildPythonPackage {
     build
     packaging
     requests
-    tomli
     virtualenv
   ];
 
