From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.zeroconf: 0.60.0 -> 0.61.0
Date: Tue, 02 May 2023 21:43:00 +0000
Message-ID: <229548.patch.67fff45e4b02@nixpkgs.nixlore.dev>
In-Reply-To: <229548@nixpkgs.nixlore.dev>
References: <229548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229548/commits/67fff45e4b02cdfc6002fdcd4dddf7fe1dc6861e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.60.0...0.61.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.61.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index ac920668c940..5030857a86af 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.60.0";
+  version = "0.61.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-8DAklQhvZ5/NSWDVZQEaRHz+wb05tMPnVT8TvTho+Sc=";
+    hash = "sha256-I2j7eflLC30gHOoEDkbvdZyxGumgoeVMyVVdz+Dmhls=";
   };
 
   nativeBuildInputs = [
