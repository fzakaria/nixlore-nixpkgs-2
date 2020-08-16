From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rsa: 4.1.1 -> 4.6
Date: Sun, 16 Aug 2020 06:40:25 +0000
Message-ID: <95560.patch.f21758f30425@nixpkgs.nixlore.dev>
In-Reply-To: <95560@nixpkgs.nixlore.dev>
References: <95560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95560/commits/f21758f30425631ef0369212d0194875192b0e4f
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
index 41bb4f17a1d3..228dfa587f1c 100644
--- a/pkgs/development/python-modules/rsa/default.nix
+++ b/pkgs/development/python-modules/rsa/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "rsa";
-  version = "4.1.1";
+  version = "4.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1a7245638fa914ed6196b5e88fa5064cd95c7e65df800ec5d4f288e2b19fb4af";
+    sha256 = "1yl1svkr4skn3qb571s0p6pss9xnv2w09sbgy6dqbpa4cykab7hh";
   };
 
   checkInputs = [ unittest2 mock ];
