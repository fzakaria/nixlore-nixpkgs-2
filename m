From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.eth-typing: 3.1.0 -> 3.2.0
Date: Tue, 17 Jan 2023 08:44:08 +0000
Message-ID: <211203.patch.7f2e083d7a1c@nixpkgs.nixlore.dev>
In-Reply-To: <211203@nixpkgs.nixlore.dev>
References: <211203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211203/commits/7f2e083d7a1cde20571cadd9a5a7e89d13d5e8bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ethereum/eth-typing/compare/refs/tags/v3.1.0...v3.2.0

Changelog: https://github.com/ethereum/eth-typing/blob/v3.2.0/docs/release_notes.rst
---
 pkgs/development/python-modules/eth-typing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eth-typing/default.nix b/pkgs/development/python-modules/eth-typing/default.nix
index d2185302239d..e89f85d8492f 100644
--- a/pkgs/development/python-modules/eth-typing/default.nix
+++ b/pkgs/development/python-modules/eth-typing/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "eth-typing";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "ethereum";
     repo = "eth-typing";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Xk/IfW1zuNbGdYAxXTNL9kL+ZW1bWruZ21KFV9+lv/E=";
+    hash = "sha256-klN38pIQ9ZOFV7dzXNvylPGfifR8pXRLTJ3VE579AY0=";
   };
 
   checkInputs = [
