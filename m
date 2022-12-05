From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.ical: 4.2.0 -> 4.2.1
Date: Mon, 05 Dec 2022 23:06:27 +0000
Message-ID: <204708.patch.1e89ee13ceae@nixpkgs.nixlore.dev>
In-Reply-To: <204708@nixpkgs.nixlore.dev>
References: <204708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204708/commits/1e89ee13ceae337cd3d64873cd61d399fec9dc08
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/refs/tags/4.2.0...4.2.1

Changelog: https://github.com/allenporter/ical/releases/tag/4.2.1
---
 pkgs/development/python-modules/ical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index f3b7641bb609..8cdc0383c22a 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "ical";
-  version = "4.2.0";
+  version = "4.2.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-wDRvWpH06dvpFbiGisjcLLoUPvp1haGYcxayniCE3hQ=";
+    hash = "sha256-Ws5P6NTkqrJDSlKrmumdFg/Ud+DwlJafYR9ZOZXwV3M=";
   };
 
   propagatedBuildInputs = [
