From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.zeroconf: 0.104.0 -> 0.105.0
Date: Mon, 11 Sep 2023 19:29:32 +0000
Message-ID: <254616.patch.7f1a19449ea2@nixpkgs.nixlore.dev>
In-Reply-To: <254616@nixpkgs.nixlore.dev>
References: <254616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254616/commits/7f1a19449ea27da2dfa85d002e05f0950dec1e79
X-GitHub-Login: fabaff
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
