From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.zeroconf: 0.108.0 -> 0.109.0
Date: Thu, 14 Sep 2023 20:14:25 +0000
Message-ID: <255177.patch.f484287675c2@nixpkgs.nixlore.dev>
In-Reply-To: <255177@nixpkgs.nixlore.dev>
References: <255177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255177/commits/f484287675c2fdd642414cee3d6e5a653a9ef23e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.108.0...0.109.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.109.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 5e31db44cfbb..fd4c0cc76450 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.108.0";
+  version = "0.109.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-XwSWKuj8gRe4PO0GaV+C4C5plDX9vkDhMjmSx1TpINE=";
+    hash = "sha256-Z1dYfqKfu/QnoE0pGEJTvux5xuKXg9SUcHSGOyxN2DE=";
   };
 
   nativeBuildInputs = [
