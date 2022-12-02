From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.appthreat-vulnerability-db: 4.0.4 -> 4.1.5
Date: Fri, 02 Dec 2022 16:22:14 +0000
Message-ID: <204139.patch.c5539bc2127e@nixpkgs.nixlore.dev>
In-Reply-To: <204139@nixpkgs.nixlore.dev>
References: <204139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204139/commits/c5539bc2127eccc327d9ef10b8ab2d031083443a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppThreat/vulnerability-db/compare/refs/tags/v4.0.4...v4.1.5

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v4.1.5
---
 .../python-modules/appthreat-vulnerability-db/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 0553b08cab38..323fa15c2252 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
-  version = "4.0.4";
+  version = "4.1.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "AppThreat";
     repo = "vulnerability-db";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-Fn0KaIkP4WnXOT87qaXNqM+GcQcqiuxcSK6yq1+MmGE=";
+    sha256 = "sha256-A3ISQPxt80mjzIqmivnEkqIq9CGp67/rjhm0/bycHcs=";
   };
 
   propagatedBuildInputs = [
