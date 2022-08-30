From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.mcstatus: 9.4.0 -> 9.4.2
Date: Tue, 30 Aug 2022 15:01:31 +0000
Message-ID: <188979.patch.57d2fd3d8017@nixpkgs.nixlore.dev>
In-Reply-To: <188979@nixpkgs.nixlore.dev>
References: <188979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188979/commits/57d2fd3d80178b78e1e7cbfe6cb0887f18474f09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcstatus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcstatus/default.nix b/pkgs/development/python-modules/mcstatus/default.nix
index b4339838a2b7..804ef7cbd760 100644
--- a/pkgs/development/python-modules/mcstatus/default.nix
+++ b/pkgs/development/python-modules/mcstatus/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "mcstatus";
-  version = "9.4.0";
+  version = "9.4.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "py-mine";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-iFm4QUVQJoilbG68CbalXqyRrhxQ8ZivofPAi1AOETg=";
+    hash = "sha256-FQmVQ7HBpFnVTEBU1ynAVjvmT0Yz7m4ygkkFtKi4Q9A=";
   };
 
   nativeBuildInputs = [
