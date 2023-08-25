From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.aemet-opendata: 0.3.0 -> 0.4.3
Date: Fri, 25 Aug 2023 08:36:42 +0000
Message-ID: <251325.patch.3e1679d8e127@nixpkgs.nixlore.dev>
In-Reply-To: <251325@nixpkgs.nixlore.dev>
References: <251325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251325/commits/3e1679d8e127d80930ed1837812a551abffcab48
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/AEMET-OpenData/compare/refs/tags/0.3.0...0.4.3

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.4.3
---
 pkgs/development/python-modules/aemet-opendata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index 40c580d149683..9a4b14e8cec9e 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.3.0";
+  version = "0.4.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     rev = "refs/tags/${version}";
-    hash = "sha256-Wq22OyNbEg2v6ytUY3PshtDsYllXt+31LEw+9TvC6oM=";
+    hash = "sha256-iUO217IvxL933Bz0qRRc9k4DhkhjfU573zt06QL8fko=";
   };
 
   nativeBuildInputs = [
