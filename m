From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.redis: 4.5.1 -> 4.5.4
Date: Thu, 30 Mar 2023 01:17:06 +0000
Message-ID: <223831.patch.8113ae720e31@nixpkgs.nixlore.dev>
In-Reply-To: <223831@nixpkgs.nixlore.dev>
References: <223831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223831/commits/8113ae720e31119106d296796a3942e175ae3a85
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2023-28858 and CVE-2023-28859

Changelog: https://github.com/redis/redis-py/releases/tag/v4.5.2
           https://github.com/redis/redis-py/releases/tag/v4.5.3
           https://github.com/redis/redis-py/releases/tag/v4.5.4
---
 pkgs/development/python-modules/redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index 667531eba6ce..d99b25374a13 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "redis";
-  version = "4.5.1";
+  version = "4.5.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Huw3Qc2kCNOl+Et40InIuNiV8hs7BQmINR6SX68gKGQ=";
+    hash = "sha256-c+w12k2iZ9aEfkf2hzD91fYuLKaePvWIXGp4qTdMOJM=";
   };
 
   propagatedBuildInputs = [
