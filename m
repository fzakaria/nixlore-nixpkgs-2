From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.txaio: 22.2.1 -> 23.1.1
Date: Tue, 17 Jan 2023 08:16:22 +0000
Message-ID: <211198.patch.73ca9d5f2011@nixpkgs.nixlore.dev>
In-Reply-To: <211198@nixpkgs.nixlore.dev>
References: <211198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211198/commits/73ca9d5f201110a91c92d5592f59f6904582f6dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crossbario/txaio/blob/v23.1.1/docs/releases.rst
---
 pkgs/development/python-modules/txaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index ef1f286c0014..3c7f94ed4d30 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "txaio";
-  version = "22.2.1";
+  version = "23.1.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LkWCtw8EsjRZCCVGhKmEIGwNm1DjB0okpMVauiHSTQE=";
+    hash = "sha256-+akhbpduXjJG39ESrXrVXKkVYGtguEp1esdpvUBP9wQ=";
   };
 
   propagatedBuildInputs = [
