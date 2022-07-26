From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.boltons: 20.2.1 -> 21.0.0
Date: Tue, 26 Jul 2022 12:02:46 +0000
Message-ID: <182964.patch.5da403cc4182@nixpkgs.nixlore.dev>
In-Reply-To: <182964@nixpkgs.nixlore.dev>
References: <182964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182964/commits/5da403cc418250ae45b42eb226e5fff58e9270fb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boltons/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/boltons/default.nix b/pkgs/development/python-modules/boltons/default.nix
index f884e164d639..c5c2ecb68bc4 100644
--- a/pkgs/development/python-modules/boltons/default.nix
+++ b/pkgs/development/python-modules/boltons/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "boltons";
-  version = "20.2.1";
+  version = "21.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "mahmoud";
     repo = "boltons";
     rev = version;
-    hash = "sha256-iCueZsi/gVbko7MW43vaUQMWRVI/YhmdfN29gD6AgG8=";
+    hash = "sha256-8HO7X2PQEbQIQsCa2cMHQI3rlofVT22GYrWNXY34MLk=";
   };
 
   checkInputs = [
@@ -34,12 +34,6 @@ buildPythonPackage rec {
     })
   ];
 
-  disabledTests = [
-    # This test is broken without this PR. Merged but not released
-    # https://github.com/mahmoud/boltons/pull/283
-    "test_frozendict"
-  ];
-
   pythonImportsCheck = [
     "boltons"
   ];
