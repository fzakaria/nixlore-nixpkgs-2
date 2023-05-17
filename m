From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xlsxwriter: 3.0.3 -> 3.1.0
Date: Wed, 17 May 2023 09:06:16 +0000
Message-ID: <232387.patch.610272f55aea@nixpkgs.nixlore.dev>
In-Reply-To: <232387@nixpkgs.nixlore.dev>
References: <232387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232387/commits/610272f55aeac21d7ab4092cf14a037da47f3329
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jmcnamara/XlsxWriter/compare/RELEASE_3.0.3...RELEASE_3.1.0
---
 pkgs/development/python-modules/xlsxwriter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xlsxwriter/default.nix b/pkgs/development/python-modules/xlsxwriter/default.nix
index 4cf7842464ab..d1dda119078a 100644
--- a/pkgs/development/python-modules/xlsxwriter/default.nix
+++ b/pkgs/development/python-modules/xlsxwriter/default.nix
@@ -7,16 +7,16 @@
 
 buildPythonPackage rec {
   pname = "xlsxwriter";
-  version = "3.0.3";
+  version = "3.1.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "jmcnamara";
     repo = "XlsxWriter";
     rev = "RELEASE_${version}";
-    hash = "sha256-9fIxNkOdM+Bz1F9AWq02H3LLQnefxGSAtp9kM2OtJ9M=";
+    hash = "sha256-wlNtJQPX7oHUzscZP6TKoJz0aCPreyDLl51XI1i4IsY=";
   };
 
   nativeCheckInputs = [
