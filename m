From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.google-i18n-address: 3.0.0 -> 3.1.0
Date: Tue, 27 Jun 2023 21:36:00 +0000
Message-ID: <240203.patch.c3bef6b69306@nixpkgs.nixlore.dev>
In-Reply-To: <240203@nixpkgs.nixlore.dev>
References: <240203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240203/commits/c3bef6b69306756628922921c4c08a6236cd6bff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mirumee/google-i18n-address/compare/refs/tags/3.0.0...3.1.0

Changelog: https://github.com/mirumee/google-i18n-address/releases/tag/3.1.0
---
 .../python-modules/google-i18n-address/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-i18n-address/default.nix b/pkgs/development/python-modules/google-i18n-address/default.nix
index 3c9b8e6f0516..124a725c565b 100644
--- a/pkgs/development/python-modules/google-i18n-address/default.nix
+++ b/pkgs/development/python-modules/google-i18n-address/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "google-i18n-address";
-  version = "3.0.0";
+  version = "3.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "mirumee";
     repo = "google-i18n-address";
     rev = "refs/tags/${version}";
-    hash = "sha256-eh0NcGJfIjCmgTyfSOlDNLrCvMnZKzkJkQb3txVmFAo=";
+    hash = "sha256-dW/1wwnFDjYpym1ZaSZ7mOLpkHxsvuAHC8zBRekxWaw=";
   };
 
   nativeBuildInputs = [
