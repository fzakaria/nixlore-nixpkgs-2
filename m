From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.cert-chain-resolver: 1.0.1 -> 1.1.0
Date: Mon, 21 Aug 2023 18:01:33 +0000
Message-ID: <250586.patch.1974538e6898@nixpkgs.nixlore.dev>
In-Reply-To: <250586@nixpkgs.nixlore.dev>
References: <250586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250586/commits/1974538e6898a0884eb293d606a0d63a54a30e8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rkoopmans/python-certificate-chain-resolver/compare/1.0.1...1.1.0
---
 .../python-modules/cert-chain-resolver/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cert-chain-resolver/default.nix b/pkgs/development/python-modules/cert-chain-resolver/default.nix
index cdd26163d2fd1..bba1dff0b28e8 100644
--- a/pkgs/development/python-modules/cert-chain-resolver/default.nix
+++ b/pkgs/development/python-modules/cert-chain-resolver/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "cert-chain-resolver";
-  version = "1.0.1";
+  version = "1.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "rkoopmans";
     repo = "python-certificate-chain-resolver";
     rev = version;
-    hash = "sha256-NLTRx6J6pjs7lyschHN5KtgrnpQpEyvZ2zz0pSd5sc4=";
+    hash = "sha256-2itpu/Ap5GNnqAiw3Cp+8rndreWlwfPd+WwM99G7U2E=";
   };
 
   propagatedBuildInputs = [
