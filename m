From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.httpx-socks: 0.7.6 -> 0.7.7
Date: Wed, 16 Aug 2023 07:32:39 +0000
Message-ID: <249485.patch.27d7fbd25825@nixpkgs.nixlore.dev>
In-Reply-To: <249485@nixpkgs.nixlore.dev>
References: <249485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249485/commits/27d7fbd258250355def6d41b04b9d325c4648670
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/romis2012/httpx-socks/compare/refs/tags/v0.7.6...v0.7.7

Changelog: https://github.com/romis2012/httpx-socks/releases/tag/v0.7.7
---
 pkgs/development/python-modules/httpx-socks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 996db8ec1b30..9a8256d977c6 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "httpx-socks";
-  version = "0.7.6";
+  version = "0.7.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "romis2012";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-rLcYC8IO2eCWAL4QIiUg/kyigybq6VNTUjNDXx4KPHc=";
+    hash = "sha256-kbVn6TXfJtWO+4GlPOr0s8ZNN97tJcwrEuljNVe1SAw=";
   };
 
   nativeBuildInputs = [
