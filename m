From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mautrix: 0.19.7 -> 0.19.8
Date: Sat, 08 Apr 2023 07:09:28 +0000
Message-ID: <225267.patch.ea4dafd6878f@nixpkgs.nixlore.dev>
In-Reply-To: <225267@nixpkgs.nixlore.dev>
References: <225267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225267/commits/ea4dafd6878fdefd1dda0772a2e19c71338b036a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mautrix/python/compare/refs/tags/v0.19.7...v0.19.8

Changelog: https://github.com/mautrix/python/releases/tag/v0.19.8
---
 pkgs/development/python-modules/mautrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 66c040f66f35..8004d8129a09 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.19.7";
+  version = "0.19.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "mautrix";
     repo = "python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-uL4eNMe+NXyE+kLy87zZPNBDuMnAt3KHT01ryFVfBZU=";
+    hash = "sha256-AQJyOpPzmDqynp8zXw8BF52kUCOgmZrNceF6/cneig0=";
   };
 
   propagatedBuildInputs = [
