From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.filedepot: 0.9.0 -> 0.10.0
Date: Tue, 20 Jun 2023 06:33:39 +0000
Message-ID: <238705.patch.9ccbc6641105@nixpkgs.nixlore.dev>
In-Reply-To: <238705@nixpkgs.nixlore.dev>
References: <238705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238705/commits/9ccbc66411058793a756fdfa364a0eb52b0c5d17
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/amol-/depot/releases/tag/0.10.0
---
 pkgs/development/python-modules/filedepot/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/filedepot/default.nix b/pkgs/development/python-modules/filedepot/default.nix
index 5d27db98a87c..a73c282c160f 100644
--- a/pkgs/development/python-modules/filedepot/default.nix
+++ b/pkgs/development/python-modules/filedepot/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , flaky
+, google-cloud-storage
 , mock
 , paste
 , pillow
@@ -15,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "filedepot";
-  version = "0.9.0";
+  version = "0.10.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -24,11 +25,12 @@ buildPythonPackage rec {
     owner = "amol-";
     repo = "depot";
     rev = "refs/tags/${version}";
-    hash = "sha256-OJc4Qwar3sKhKKF1WldwaueRG7FCboWT2wXYldHJbPU=";
+    hash = "sha256-vPceky5cvmy3MooWz7dRdy68VoAHN7i3a7egBs4dPE8=";
   };
 
   propagatedBuildInputs = [
     anyascii
+    google-cloud-storage
   ];
 
   nativeCheckInputs = [
