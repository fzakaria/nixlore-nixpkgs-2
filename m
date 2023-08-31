From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.clarifai: 9.5.2 -> 9.7.1
Date: Thu, 31 Aug 2023 01:50:44 +0000
Message-ID: <252471.patch.c736c29f0b3e@nixpkgs.nixlore.dev>
In-Reply-To: <252471@nixpkgs.nixlore.dev>
References: <252471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252471/commits/c736c29f0b3eab0c20d2fcb0a69479808ff99535
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarifai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clarifai/default.nix b/pkgs/development/python-modules/clarifai/default.nix
index ffc02aa60480d..8f6fdc18509ff 100644
--- a/pkgs/development/python-modules/clarifai/default.nix
+++ b/pkgs/development/python-modules/clarifai/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "clarifai";
-  version = "9.5.2";
+  version = "9.7.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "Clarifai";
     repo = "clarifai-python-utils";
     rev = "refs/tags/${version}";
-    hash = "sha256-29by0YAQ7qc0gL/3lAFOk4FLDB5Qv4X9QDyK49gfyAo=";
+    hash = "sha256-/zgHgD2kf3ZG7Mu9AEBfOwqpcD0Ye0LVrFxLeuGurCM=";
   };
 
   propagatedBuildInputs = [
