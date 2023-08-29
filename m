From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.us: update meta
Date: Tue, 29 Aug 2023 04:44:20 +0000
Message-ID: <252076.patch.9f858f2b5bee@nixpkgs.nixlore.dev>
In-Reply-To: <252076@nixpkgs.nixlore.dev>
References: <252076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252076/commits/9f858f2b5beea242404fcc5c9cf477a1dec548f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/us/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
index a6de4cfcb0cff..9dbc28c8c3631 100644
--- a/pkgs/development/python-modules/us/default.nix
+++ b/pkgs/development/python-modules/us/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   doCheck = false; # pypi version doesn't include tests
 
-  meta = {
+  meta = with lib; {
     description = "A package for easily working with US and state metadata";
     longDescription = ''
     all US states and territories, postal abbreviations, Associated Press style
@@ -38,6 +38,7 @@ buildPythonPackage rec {
     census, congressional districts, counties, and census tracts
     '';
     homepage = "https://github.com/unitedstates/python-us/";
-    license = lib.licenses.bsd3;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
 }
