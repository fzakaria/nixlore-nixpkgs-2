From: "Ruud van Asseldonk" <ruud@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypy: 0.770 -> 0.780
Date: Wed, 17 Jun 2020 13:52:14 +0000
Message-ID: <90675.patch.9ede0d1d943c@nixpkgs.nixlore.dev>
In-Reply-To: <90675@nixpkgs.nixlore.dev>
References: <90675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90675/commits/9ede0d1d943cb2bc619a1438138547b008a3e29c
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index bcd0ab4a6c62..77de33b9fb2a 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -5,12 +5,12 @@
 
 buildPythonPackage rec {
   pname = "mypy";
-  version = "0.770";
+  version = "0.780";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1bm40nx9g1n4nj1309cijnh0ns4qbhym3agyl537nc4vxw3paqla";
+    sha256 = "138pbm4pvqsx88x70vdsxas9n17qapkhagi7y8js16i8k9hkpwaf";
   };
 
   propagatedBuildInputs = [ typed-ast psutil mypy-extensions typing-extensions ];
