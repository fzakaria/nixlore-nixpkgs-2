From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.neo4j: 4.4.5 -> 4.4.6
Date: Thu, 08 Sep 2022 07:38:20 +0000
Message-ID: <190276.patch.9bf7b01f3bab@nixpkgs.nixlore.dev>
In-Reply-To: <190276@nixpkgs.nixlore.dev>
References: <190276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190276/commits/9bf7b01f3bab1fd5fc8bc950dae169360bc275b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neo4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
index 325196cba96f..a043ba7ca1ba 100644
--- a/pkgs/development/python-modules/neo4j/default.nix
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "neo4j";
-  version = "4.4.5";
+  version = "4.4.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "neo4j";
     repo = "neo4j-python-driver";
     rev = version;
-    hash = "sha256-BtftIpVKnIAwgLgdZUwHiVsKOpgy2bSb+9fC3ycpM4Y=";
+    hash = "sha256-+3qpBz/VkNwQyCdOIo9DwXl+3cTTVgvCGijYbXWm37Q=";
   };
 
   propagatedBuildInputs = [
