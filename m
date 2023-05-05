From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyzmq: 25.0.2 -> 25.1.1
Date: Fri, 05 May 2023 22:56:59 +0000
Message-ID: <230222.patch.dc1685441912@nixpkgs.nixlore.dev>
In-Reply-To: <230222@nixpkgs.nixlore.dev>
References: <230222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230222/commits/dc1685441912c82216bb676cdae7cfb891bb60e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zeromq/pyzmq/blob/v25.1.1/docs/source/changelog.md
---
 pkgs/development/python-modules/pyzmq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 80c2a06cf134..e9e7aff8311c 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyzmq";
-  version = "25.0.2";
+  version = "25.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-a4wbu3DoaNyIgBqlMsrmvU47UjN4RpK3hvF60pYuUUk=";
+    hash = "sha256-JZwiSFtxq6zfqL95cgzXvPS50SizDqVU8BrnH9v9qiM=";
   };
 
   buildInputs = [
