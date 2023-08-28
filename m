From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/69] python310Packages.pytest-param-files: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:47 +0000
Message-ID: <251880.patch.832b0cf0e51b@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/832b0cf0e51bfa052218c60ca34940cefef9004d
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-param-files/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-param-files/default.nix b/pkgs/development/python-modules/pytest-param-files/default.nix
index bf629cc356abc..efc8d6264c15f 100644
--- a/pkgs/development/python-modules/pytest-param-files/default.nix
+++ b/pkgs/development/python-modules/pytest-param-files/default.nix
@@ -9,6 +9,7 @@
 buildPythonPackage rec {
   pname = "pytest-param-files";
   version = "0.3.4";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "chrisjsewell";
@@ -17,8 +18,6 @@ buildPythonPackage rec {
     hash = "sha256-Q7wWoggJN2w2a2umQHx5TsVcugqpovBEtOKruNMZQ8A=";
   };
 
-  format = "flit";
-
   nativeBuildInputs = [ flit-core ];
 
   buildInputs = [
