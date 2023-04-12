From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.zipstream-ng: 1.3.4 -> 1.5.0
Date: Wed, 12 Apr 2023 09:39:21 +0000
Message-ID: <225870.patch.3a741b4adca9@nixpkgs.nixlore.dev>
In-Reply-To: <225870@nixpkgs.nixlore.dev>
References: <225870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225870/commits/3a741b4adca949dfa00d40c96d0724b90c8bcca1
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pR0Ps/zipstream-ng/compare/v1.3.4...v1.5.0

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/zipstream-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zipstream-ng/default.nix b/pkgs/development/python-modules/zipstream-ng/default.nix
index 0db1a3073316..93ceddf3653b 100644
--- a/pkgs/development/python-modules/zipstream-ng/default.nix
+++ b/pkgs/development/python-modules/zipstream-ng/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "zipstream-ng";
-  version = "1.3.4";
+  version = "1.5.0";
 
   disabled = pythonOlder "3.7";
   src = fetchFromGitHub {
     owner = "pR0Ps";
     repo = "zipstream-ng";
     rev = "v${version}";
-    sha256 = "NTsnGCddGDUxdHbEoM2ew756psboex3sb6MkYKtaSjQ=";
+    hash = "sha256-4pS2t5IEIUHGJRaO6f9r8xnvXWA6p1EsDQ/jpD8CMLI=";
   };
 
   pythonImportsCheck = [
