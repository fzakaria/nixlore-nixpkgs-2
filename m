From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pykeepass: 4.0.2 -> 4.0.3
Date: Sun, 26 Jun 2022 04:36:56 +0000
Message-ID: <179149.patch.35fdb21ad65d@nixpkgs.nixlore.dev>
In-Reply-To: <179149@nixpkgs.nixlore.dev>
References: <179149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179149/commits/35fdb21ad65d2d339f8a58831a50d4836d27370a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libkeepass/pykeepass/blob/v4.0.3/CHANGELOG.rst
---
 pkgs/development/python-modules/pykeepass/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index 7ee7b7e2c5b4..da5f2826e434 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -6,13 +6,15 @@
 
 buildPythonPackage rec {
   pname   = "pykeepass";
-  version = "4.0.2";
+  version = "4.0.3";
+
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "libkeepass";
     repo = "pykeepass";
     rev = "v${version}";
-    hash = "sha256-q6cBowEki5iJh04Hp1jwbWdteEu3HXtD3tG/TsYDRNI=";
+    hash = "sha256-HyveBBsd1OFWoY3PgqqaKRLBhsxgFv8PRAxEF6r+bf4=";
   };
 
   postPatch = ''
