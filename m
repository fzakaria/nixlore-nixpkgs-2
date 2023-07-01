From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.crc: 4.2.0 -> 4.3.0
Date: Sat, 01 Jul 2023 15:39:36 +0000
Message-ID: <240932.patch.e62eb7cbbe5d@nixpkgs.nixlore.dev>
In-Reply-To: <240932@nixpkgs.nixlore.dev>
References: <240932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240932/commits/e62eb7cbbe5da9d022d07d09b049ee61ce5b91a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crc/default.nix b/pkgs/development/python-modules/crc/default.nix
index 6117ad4c5aea..16f04f180e45 100644
--- a/pkgs/development/python-modules/crc/default.nix
+++ b/pkgs/development/python-modules/crc/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "crc";
-  version = "4.2.0";
+  version = "4.3.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Nicoretti";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-h/RVMIJX+Lyted0FHNBcKY54EiirSclkBXCpAQSATq8=";
+    hash = "sha256-rH/jc6/gxww3NSCYrhu+InZX1HTTdJFfa52ioU8AclY=";
   };
 
   nativeBuildInputs = [ poetry-core ];
