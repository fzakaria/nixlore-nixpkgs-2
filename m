From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python311Packages.zeroconf: 0.88.0 -> 0.89.0
Date: Sun, 03 Sep 2023 07:24:01 +0000
Message-ID: <253066.patch.1ed291e45ecb@nixpkgs.nixlore.dev>
In-Reply-To: <253066@nixpkgs.nixlore.dev>
References: <253066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253066/commits/1ed291e45ecb0339f68538da1548d02c1a06b4e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.88.0...0.89.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.89.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 0fb2134276e44..5e49ba7ff3872 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.88.0";
+  version = "0.89.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-PE/KK2MFSVinaCLztdu7LS+gSemlq4UzVVwSjK+9yiM=";
+    hash = "sha256-u4uTmeot6rmEP4S7KIxHBqq2gwaaPAo0DIkqqBhBENA=";
   };
 
   nativeBuildInputs = [
