From: "Anton Plotnikov" <plotnikovanton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-sam-translator: 1.27.0 -> 1.30.1
Date: Fri, 20 Nov 2020 13:39:47 +0000
Message-ID: <104383.patch.65c41ff9fa58@nixpkgs.nixlore.dev>
In-Reply-To: <104383@nixpkgs.nixlore.dev>
References: <104383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104383/commits/65c41ff9fa589980f475774fec4ded6cd3cee548
X-GitHub-Login: pltanton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aws-sam-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 9073df2600dd..fb01f82ee30e 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.27.0";
+  version = "1.30.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0m24cdiry8p74s5ysyriy6wks4ic8782sf21q4yvlwfn9hpi4n1j";
+    sha256 = "0d9ppd94x2kw404m49ajswmmxgdngbs4p5ajyrdvnlivfzqbv7dx";
   };
 
   # Tests are not included in the PyPI package
