From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.zeroconf: 0.64.1 -> 0.66.0
Date: Sat, 10 Jun 2023 20:28:08 +0000
Message-ID: <237111.patch.6f3a7c5b5524@nixpkgs.nixlore.dev>
In-Reply-To: <237111@nixpkgs.nixlore.dev>
References: <237111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237111/commits/6f3a7c5b5524c6bc21bbb7d9dbdaa424d877e2bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.64.1...0.66.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.66.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index d5d9b0ef1c6a..9fa801c92f15 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.64.1";
+  version = "0.66.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-tzK3sv57v/8ZUVf436chxbpwKJtw11cL91CdnctTRGg=";
+    hash = "sha256-JNeEVq6bwLK10RKLkLsA8OwK6hcUHzvkI/LTyafK48A=";
   };
 
   nativeBuildInputs = [
