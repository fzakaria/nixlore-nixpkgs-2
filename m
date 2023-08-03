From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.publicsuffixlist: 0.10.0.20230719 -> 0.10.0.20230730
Date: Thu, 03 Aug 2023 17:26:54 +0000
Message-ID: <247006.patch.61915f750c99@nixpkgs.nixlore.dev>
In-Reply-To: <247006@nixpkgs.nixlore.dev>
References: <247006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247006/commits/61915f750c99365f63e839aa414875e4df53dac0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 49497adbf155..c671d929a143 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "publicsuffixlist";
-  version = "0.10.0.20230719";
+  version = "0.10.0.20230730";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-m1P9/gbgfm2l5lddq+EGmM64IQUFfbzdmIZe4eX+Cm0=";
+    hash = "sha256-HNOEfsHrwCBpcVYwlYrWe9/rfn+fNfaZ0w/EEpjO7aw=";
   };
 
   passthru.optional-dependencies = {
