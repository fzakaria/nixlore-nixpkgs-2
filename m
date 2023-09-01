From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.funsor: 0.4.5 -> 0.4.6
Date: Fri, 01 Sep 2023 07:59:24 +0000
Message-ID: <252724.patch.a4614ff22fc5@nixpkgs.nixlore.dev>
In-Reply-To: <252724@nixpkgs.nixlore.dev>
References: <252724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252724/commits/a4614ff22fc5a478a0fbf51fcd827f08204d83bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/funsor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
index a5250afff4712..a08e2a6e4ebc7 100644
--- a/pkgs/development/python-modules/funsor/default.nix
+++ b/pkgs/development/python-modules/funsor/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "funsor";
-  version = "0.4.5";
+  version = "0.4.6";
 
   disabled = pythonOlder "3.7";
 
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "pyro-ppl";
     repo = "funsor";
     rev = "refs/tags/${version}";
-    hash = "sha256-3JxnRlJN/kYstcIKt8cvDmqnp8oyoA4jkMBDVuAMa5Q=";
+    hash = "sha256-Prj1saT0yoPAP8rDE0ipBEpR3QMk4PS12VSJlxc22p8=";
   };
 
   # Disable the tests that rely on downloading assets from the internet as well as the linting checks.
