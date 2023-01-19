From: "firefly-cpp" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tcxreader: 0.4.2 -> 0.4.4
Date: Thu, 19 Jan 2023 14:44:00 +0000
Message-ID: <211590.patch.bcfa56c57787@nixpkgs.nixlore.dev>
In-Reply-To: <211590@nixpkgs.nixlore.dev>
References: <211590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211590/commits/bcfa56c577878344d66580235cb42fe1593a9375
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcxreader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tcxreader/default.nix b/pkgs/development/python-modules/tcxreader/default.nix
index ec4abfd886d4..8fac95d4fa2a 100644
--- a/pkgs/development/python-modules/tcxreader/default.nix
+++ b/pkgs/development/python-modules/tcxreader/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "tcxreader";
-  version = "0.4.2";
+  version = "0.4.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "alenrajsp";
     repo = "tcxreader";
     rev = "v${version}";
-    hash = "sha256-YJDuyInO5FCIdz7xE29qOpuH6rPKvO4FZChjgXdc+Aw=";
+    hash = "sha256-UJ6F+GcdF0b2gALQWepLyCnWm+6RKBRnBt1eJNoRRzo=";
   };
 
   checkInputs = [
