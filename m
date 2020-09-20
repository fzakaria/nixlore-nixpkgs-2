From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.mock-open: 1.3.1 -> 1.3.2
Date: Sun, 20 Sep 2020 20:59:25 +0000
Message-ID: <98347.patch.9063398928d4@nixpkgs.nixlore.dev>
In-Reply-To: <98347@nixpkgs.nixlore.dev>
References: <98347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98347/commits/9063398928d4834124f509609915b079a5f39dd3
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b103ddb9abc757b818303207f73c0de6108fb20b)
---
 pkgs/development/python-modules/mock-open/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mock-open/default.nix b/pkgs/development/python-modules/mock-open/default.nix
index 449430a593d1..7b6c97b8253f 100644
--- a/pkgs/development/python-modules/mock-open/default.nix
+++ b/pkgs/development/python-modules/mock-open/default.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = "mock-open";
-  version = "1.3.1";
+  version = "1.3.2";
 
   # no tests in PyPI tarball
   src = fetchFromGitHub {
     owner = "nivbend";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0ikhrhlkl5c7qbigpsv44jw89ws1z7j06gzyg5dh1ki533ifbjm2";
+    sha256 = "08m8mq7wws59zir06b7dzikb6gl6plq3kk2zqrmar6922zcbnk8m";
   };
 
   propagatedBuildInputs = lib.optional (pythonOlder "3.3") mock;
