From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.unicrypto: 0.0.2 -> 0.0.5
Date: Mon, 28 Mar 2022 07:43:04 +0000
Message-ID: <166045.patch.b0d31a697f9b@nixpkgs.nixlore.dev>
In-Reply-To: <166045@nixpkgs.nixlore.dev>
References: <166045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166045/commits/b0d31a697f9bd46d43caf58082cda5d5ea5be8ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unicrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unicrypto/default.nix b/pkgs/development/python-modules/unicrypto/default.nix
index 53a425b130ff..56a57ccaf0ef 100644
--- a/pkgs/development/python-modules/unicrypto/default.nix
+++ b/pkgs/development/python-modules/unicrypto/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "unicrypto";
-  version = "0.0.2";
+  version = "0.0.5";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ripcH3XJW5i8+Sc6N5OzMrIfHzbjFbHmEiwRP24rRRo=";
+    hash = "sha256-aSQPJgSTNGhh5jlpfi/aJF8UZWx98grm2eaxuzassp4=";
   };
 
   propagatedBuildInputs = [
