From: "Florian Pester" <florian.pester@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.python-miio: 0.5.3 -> 0.5.4
Date: Fri, 20 Nov 2020 18:29:52 +0000
Message-ID: <104402.patch.2300ab46d6fb@nixpkgs.nixlore.dev>
In-Reply-To: <104402@nixpkgs.nixlore.dev>
References: <104402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104402/commits/2300ab46d6fb8afeb658a773e5b15cdb19274e14
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-miio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
index 6bd140ae5b4c..1d3203cc548d 100644
--- a/pkgs/development/python-modules/python-miio/default.nix
+++ b/pkgs/development/python-modules/python-miio/default.nix
@@ -19,11 +19,11 @@
 
 buildPythonPackage rec {
   pname = "python-miio";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "3be5275b569844dfa267c80a1e23dc0957411dd501cae0ed3cccf43467031ceb";
+    sha256 = "0fdx4ygyjimi9hw3prfnml44s50qljjkcgv7wpgmrxy25jxx6vss";
   };
 
   postPatch = ''
