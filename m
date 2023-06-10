From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.zeroconf: 0.64.0 -> 0.64.1
Date: Sat, 10 Jun 2023 20:28:07 +0000
Message-ID: <237111.patch.3e4fdbd63f9a@nixpkgs.nixlore.dev>
In-Reply-To: <237111@nixpkgs.nixlore.dev>
References: <237111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237111/commits/3e4fdbd63f9ab77c81921c22e60ba1bdcd0ddc20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.64.0...0.64.1

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.64.1
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 075f2c58f491..d5d9b0ef1c6a 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.64.0";
+  version = "0.64.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-u9MZoJyTmbUBeFbsw2EtwfNDzXKAZOwNc+4TanbQg3A=";
+    hash = "sha256-tzK3sv57v/8ZUVf436chxbpwKJtw11cL91CdnctTRGg=";
   };
 
   nativeBuildInputs = [
