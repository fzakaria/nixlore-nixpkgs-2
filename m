From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dnfile: 0.12.0 -> 0.13.0
Date: Sat, 17 Dec 2022 15:05:00 +0000
Message-ID: <206556.patch.0d98057c8760@nixpkgs.nixlore.dev>
In-Reply-To: <206556@nixpkgs.nixlore.dev>
References: <206556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206556/commits/0d98057c8760b4ca03970484d44fa4aa66d3a27c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/malwarefrank/dnfile/blob/v0.13.0/HISTORY.rst
---
 pkgs/development/python-modules/dnfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dnfile/default.nix b/pkgs/development/python-modules/dnfile/default.nix
index 83ce068a760f..7bcfdf34c2de 100644
--- a/pkgs/development/python-modules/dnfile/default.nix
+++ b/pkgs/development/python-modules/dnfile/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "dnfile";
-  version = "0.12.0";
+  version = "0.13.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "malwarefrank";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-r3DupEyMEXOFeSDo9k0LmGM/TGMbbpVW7zCoUA4oG8Y=";
+    hash = "sha256-TH30gEoxXkaDac6hJsGQFWzwDeqzdZ19HK8i/3Dlh8k=";
     fetchSubmodules = true;
   };
 
