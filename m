From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.zeroconf: 0.105.0 -> 0.106.0
Date: Mon, 11 Sep 2023 19:29:33 +0000
Message-ID: <254616.patch.f720420b4822@nixpkgs.nixlore.dev>
In-Reply-To: <254616@nixpkgs.nixlore.dev>
References: <254616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254616/commits/f720420b4822a38bc265abf6efdc0f854e7fa32b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.105.0...0.106.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.106.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index faaf755cd779..5553eb5b5afa 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.105.0";
+  version = "0.106.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-0p7jqRelaahxsSeT+gNPN4DrsgkfG3gN2UcBQc+srOE=";
+    hash = "sha256-/R/BI3GsdDg3pZxdiw8QP4HAs9cgXfLCDX8DjplHdqQ=";
   };
 
   nativeBuildInputs = [
