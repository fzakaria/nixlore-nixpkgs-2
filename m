From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python311Packages.zeroconf: 0.104.0 -> 0.105.0
Date: Thu, 14 Sep 2023 00:04:33 +0000
Message-ID: <255038.patch.9988fb008eac@nixpkgs.nixlore.dev>
In-Reply-To: <255038@nixpkgs.nixlore.dev>
References: <255038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255038/commits/9988fb008eaca2f45b4fbb8bf59ec7cdc45050a0
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.104.0...0.105.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.105.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 2e38cabe98eb..faaf755cd779 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.104.0";
+  version = "0.105.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-ViS0lVPDzAAkfvvdCvbiHVNE+2bKxUGK6jR/UTjWRQA=";
+    hash = "sha256-0p7jqRelaahxsSeT+gNPN4DrsgkfG3gN2UcBQc+srOE=";
   };
 
   nativeBuildInputs = [
