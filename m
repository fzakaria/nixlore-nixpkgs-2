From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.hahomematic: 2022.8.11 -> 2022.8.12
Date: Tue, 23 Aug 2022 18:31:29 +0000
Message-ID: <188065.patch.4c59b1b54723@nixpkgs.nixlore.dev>
In-Reply-To: <188065@nixpkgs.nixlore.dev>
References: <188065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188065/commits/4c59b1b54723f9b54e90f1953a27abfb0232d154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 0b9a25fb2be6..d6530b89179a 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2022.8.11";
+  version = "2022.8.12";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-hGB9nmMFdn6vdehq/eTexOcuU7aBAe8BhrRpyfqEWtI=";
+    sha256 = "sha256-p5qnDLieFZa2Vp1KK1HkXJwGEGpZMfGdEITNz+YtnGk=";
   };
 
   propagatedBuildInputs = [
