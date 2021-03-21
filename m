From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.asdf: 2.7.1 -> 2.7.3
Date: Sun, 21 Mar 2021 09:21:14 +0000
Message-ID: <117108.patch.05aa0823a89f@nixpkgs.nixlore.dev>
In-Reply-To: <117108@nixpkgs.nixlore.dev>
References: <117108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117108/commits/05aa0823a89f5c986523297149b2376974448377
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf/default.nix b/pkgs/development/python-modules/asdf/default.nix
index 19c1921f7c74..b9010b8b4440 100644
--- a/pkgs/development/python-modules/asdf/default.nix
+++ b/pkgs/development/python-modules/asdf/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "asdf";
-  version = "2.7.1";
+  version = "2.7.2";
   disabled = isPy27;
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4ba2e31cb24b974a10dfae3edee23db2e6bea2d00608604d062366aa3af6e81a";
+    sha256 = "4ba2e31cb24b974a11dfae3edee23db2e6bea2d00608604d062366aa3af6e81a";
   };
 
   checkInputs = [
