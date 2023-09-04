From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.zeroconf: 0.96.0 -> 0.97.0
Date: Mon, 04 Sep 2023 21:05:40 +0000
Message-ID: <253317.patch.7af19665dcf9@nixpkgs.nixlore.dev>
In-Reply-To: <253317@nixpkgs.nixlore.dev>
References: <253317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253317/commits/7af19665dcf9d3cbb80e1609fdbf260107330c2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.96.0...0.97.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.97.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 1e3152d30de48..09da714f7aa1d 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.96.0";
+  version = "0.97.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-JBeY4nPOhlfeISvSLu77rcjQDZQ3Tdu1Asj4nCtL7Gc=";
+    hash = "sha256-qs0Ivkibxb6y9Bw2/Im9/2YabybqbJV0sORRg9RMV/M=";
   };
 
   nativeBuildInputs = [
