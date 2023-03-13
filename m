From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.google-api-python-client: 2.75.0 -> 2.81.0
Date: Mon, 13 Mar 2023 21:31:26 +0000
Message-ID: <221070.patch.ec077a9dd77a@nixpkgs.nixlore.dev>
In-Reply-To: <221070@nixpkgs.nixlore.dev>
References: <221070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221070/commits/ec077a9dd77a26e97c02a65f9cbe82bf00c969dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-api-python-client/releases/tag/v2.81.0
---
 .../python-modules/google-api-python-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
index 5e83c9859916..1f050600ea33 100644
--- a/pkgs/development/python-modules/google-api-python-client/default.nix
+++ b/pkgs/development/python-modules/google-api-python-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "google-api-python-client";
-  version = "2.75.0";
+  version = "2.81.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-DxCaK3HxTJp7SCMf7PzdOrlYYeqav1TwYKxFwgT63D0=";
+    sha256 = "sha256-j6qwubGdN5e0VdMzIMZDJTtnYf0NPzrbVHkqsVXQeVo=";
   };
 
   propagatedBuildInputs = [
