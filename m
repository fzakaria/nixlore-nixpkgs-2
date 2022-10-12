From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.pymodbus: 3.0.0 -> 3.0.1
Date: Wed, 12 Oct 2022 22:18:41 +0000
Message-ID: <195734.patch.79256e131c45@nixpkgs.nixlore.dev>
In-Reply-To: <195734@nixpkgs.nixlore.dev>
References: <195734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195734/commits/79256e131c45091efc63f2d0aa23e6c105ad2342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index 1146a3615f88..d4ea9475b1fe 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -19,13 +19,13 @@
 
 buildPythonPackage rec {
   pname = "pymodbus";
-  version = "3.0.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "riptideio";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-lhzRtoIxhChZAZhlI7MRLn7qO0xXoHTHcYRkGFJFHks=";
+    sha256 = "sha256-JoRCVbvH027+S5Lb0hnJLJSD4RuS2wzpGP3BMyEaadU=";
   };
 
   # Twisted asynchronous version is not supported due to a missing dependency
