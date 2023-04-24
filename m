From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ulid-transform: 0.6.3 -> 0.7.0
Date: Mon, 24 Apr 2023 07:31:10 +0000
Message-ID: <227918.patch.d5f6a4069848@nixpkgs.nixlore.dev>
In-Reply-To: <227918@nixpkgs.nixlore.dev>
References: <227918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227918/commits/d5f6a4069848af87122a0336a41ddbdc6bf45c39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/ulid-transform/compare/refs/tags/v0.6.3...v0.7.0

Changelog: https://github.com/bdraco/ulid-transform/releases/tag/v0.7.0
---
 pkgs/development/python-modules/ulid-transform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index 15e64927f0e2..2a73e53d66f1 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "ulid-transform";
-  version = "0.6.3";
+  version = "0.7.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-hnEzWm5DWSGq5R2KpVHo5L5XYu6Hv3ZWQ4UdGC73By0=";
+    hash = "sha256-j36LOTBLrxcxZkvwsAxedZrE3kA/rmv/A+q/zrA5Hfg=";
   };
 
   nativeBuildInputs = [
