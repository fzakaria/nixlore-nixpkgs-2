From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.meross-iot: 0.4.5.4 -> 0.4.5.6
Date: Thu, 05 Jan 2023 20:19:46 +0000
Message-ID: <209205.patch.fd445f66786c@nixpkgs.nixlore.dev>
In-Reply-To: <209205@nixpkgs.nixlore.dev>
References: <209205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209205/commits/fd445f66786c8f7c99efe1e6b36d66fc6fb3921b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/albertogeniola/MerossIot/releases/tag/0.4.5.6
---
 pkgs/development/python-modules/meross-iot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meross-iot/default.nix b/pkgs/development/python-modules/meross-iot/default.nix
index e7507bcee171..9e91bafad017 100644
--- a/pkgs/development/python-modules/meross-iot/default.nix
+++ b/pkgs/development/python-modules/meross-iot/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "meross-iot";
-  version = "0.4.5.4";
+  version = "0.4.5.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "albertogeniola";
     repo = "MerossIot";
     rev = "refs/tags/${version}";
-    hash = "sha256-HPA3oeanFHx+g0nt/nsTzG3RTCdsjNSvDCXILR271P4=";
+    hash = "sha256-rCV2C+kseCU0AGqpjbF3bs+H2T8Xr6F3v1edQdHqZSY=";
   };
 
   propagatedBuildInputs = [
