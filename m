From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.fritzconnection: 1.10.3 -> 1.11.0
Date: Mon, 30 Jan 2023 11:02:55 +0000
Message-ID: <213554.patch.fbb65f5bd454@nixpkgs.nixlore.dev>
In-Reply-To: <213554@nixpkgs.nixlore.dev>
References: <213554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213554/commits/fbb65f5bd45460e68700c29c8a5e14dba2496bca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kbr/fritzconnection/compare/refs/tags/1.10.3...1.11.0

Changelog: https://fritzconnection.readthedocs.io/en/1.11.0/sources/changes.html
---
 pkgs/development/python-modules/fritzconnection/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index f4e54cd19762..79301cf60031 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "fritzconnection";
-  version = "1.10.3";
+  version = "1.11.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -16,8 +16,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kbr";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-eRvo40VXgo+SQGeh88vRfHPnbrsVDyz03ToIgwRc43Q=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-BHlOX5STnKaIOM5tiBZ9JHNQIYVZfIPDMuSw6DAJliA=";
   };
 
   propagatedBuildInputs = [
