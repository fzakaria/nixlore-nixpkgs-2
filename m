From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python311Packages.zeroconf: 0.91.0 -> 0.92.0
Date: Sun, 03 Sep 2023 07:24:04 +0000
Message-ID: <253066.patch.3a51085c2e64@nixpkgs.nixlore.dev>
In-Reply-To: <253066@nixpkgs.nixlore.dev>
References: <253066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253066/commits/3a51085c2e64ee2c4e658a9ad21dd63009e9ce92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.91.0...0.92.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.92.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 121db0d8131c9..e99f0e4fdcea3 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.91.0";
+  version = "0.92.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-OxXADJxEigqlE2mN0oVP5p/y4bFROTSQ9MgwZRqesAA=";
+    hash = "sha256-eh923KbVAcapBzOeLMtVPGLv6vkndgp17BfNVoyIUw4=";
   };
 
   nativeBuildInputs = [
