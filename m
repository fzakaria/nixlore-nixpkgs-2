From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.rzpipe: add format
Date: Wed, 09 Aug 2023 18:54:07 +0000
Message-ID: <248173.patch.525544aa4436@nixpkgs.nixlore.dev>
In-Reply-To: <248173@nixpkgs.nixlore.dev>
References: <248173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248173/commits/525544aa4436d103381287f1c81d18c25fc16fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rzpipe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/rzpipe/default.nix b/pkgs/development/python-modules/rzpipe/default.nix
index 4960c7894030..3e831ef3e44e 100644
--- a/pkgs/development/python-modules/rzpipe/default.nix
+++ b/pkgs/development/python-modules/rzpipe/default.nix
@@ -7,6 +7,7 @@
 buildPythonPackage rec {
   pname = "rzpipe";
   version = "0.6.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.5";
 
