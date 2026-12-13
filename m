From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinytag: 2.3.0 -> 2.3.2
Date: Sun, 13 Dec 2026 12:41:59 +0000
Message-ID: <601832.patch.fb944954cbd5@nixpkgs.nixlore.dev>
In-Reply-To: <601832@nixpkgs.nixlore.dev>
References: <601832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601832/commits/fb944954cbd55bb58d1473a9d273aee27d597447
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0284da039681fb2c2c4a3c07e96945bf6c52e997)
---
 pkgs/development/python-modules/tinytag/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
index 72a6a9a0b9dd..1cc1adb8e437 100644
--- a/pkgs/development/python-modules/tinytag/default.nix
+++ b/pkgs/development/python-modules/tinytag/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tinytag";
-  version = "2.3.0";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinytag";
     repo = "tinytag";
     tag = finalAttrs.version;
-    hash = "sha256-12f2CzeicOMvYnQ6eDlHrE7UPWXcDiTGEc0sRX7rsMM=";
+    hash = "sha256-uvP3g/3gb0Hfu6BYrZANKn6L/Y5F3Ikrt/GpcI2I22U=";
   };
 
   build-system = [
