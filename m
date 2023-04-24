From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.ulid-transform: 0.7.0 -> 0.7.2
Date: Mon, 24 Apr 2023 07:31:11 +0000
Message-ID: <227918.patch.1bfbb3edde0b@nixpkgs.nixlore.dev>
In-Reply-To: <227918@nixpkgs.nixlore.dev>
References: <227918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227918/commits/1bfbb3edde0bab096064aa774c74c5597b5b5089
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/ulid-transform/compare/refs/tags/v0.7.0...v0.7.2

Changelog: https://github.com/bdraco/ulid-transform/releases/tag/v0.7.2
---
 pkgs/development/python-modules/ulid-transform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 2a73e53d66f1..e22985753812 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "ulid-transform";
-  version = "0.7.0";
+  version = "0.7.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-j36LOTBLrxcxZkvwsAxedZrE3kA/rmv/A+q/zrA5Hfg=";
+    hash = "sha256-AQeCgos/6BCvITTSnBYxefvAMWHHbJBsmbVMACl6L3o=";
   };
 
   nativeBuildInputs = [
