From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.drms: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:53 +0000
Message-ID: <257527.patch.15b5abf57a94@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/15b5abf57a94a14af7e8ff31f6df3919df5c244d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drms/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/drms/default.nix b/pkgs/development/python-modules/drms/default.nix
index 913e069f4fbe..97ea16822d88 100644
--- a/pkgs/development/python-modules/drms/default.nix
+++ b/pkgs/development/python-modules/drms/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , numpy
 , pandas
+, packaging
 , six
 , astropy
 , oldest-supported-numpy
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     pandas
+    packaging
     six
   ];
 
