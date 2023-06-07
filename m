From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.iso3166: 2.0.2 -> 2.1.1
Date: Wed, 07 Jun 2023 21:48:10 +0000
Message-ID: <236529.patch.13f13b8302de@nixpkgs.nixlore.dev>
In-Reply-To: <236529@nixpkgs.nixlore.dev>
References: <236529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236529/commits/13f13b8302deb544359cc36cb964f75e0c0d3c22
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deactivated/python-iso3166/compare/refs/tags/v2.0.2...v2.1.1

Changelog: https://github.com/deactivated/python-iso3166/blob/v2.1.1/CHANGES
---
 pkgs/development/python-modules/iso3166/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iso3166/default.nix b/pkgs/development/python-modules/iso3166/default.nix
index 27cca09990b6..d166ea496fca 100644
--- a/pkgs/development/python-modules/iso3166/default.nix
+++ b/pkgs/development/python-modules/iso3166/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "iso3166";
-  version = "2.0.2";
+  version = "2.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "deactivated";
     repo = "python-iso3166";
-    rev = version;
+    rev = "refs/tags/v${version}";
     hash = "sha256-/y7c2qSA6+WKUP9YTSaMBjBxtqAuF4nB3MKvL5P6vL0=";
   };
 
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Self-contained ISO 3166-1 country definitions";
     homepage = "https://github.com/deactivated/python-iso3166";
+    changelog = "https://github.com/deactivated/python-iso3166/blob/v${version}/CHANGES";
     license = licenses.mit;
     maintainers = with maintainers; [ zraexy ];
   };
