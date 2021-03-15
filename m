From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] add hash and version from pypi
Date: Mon, 15 Mar 2021 15:12:19 +0000
Message-ID: <116429.patch.e6336aebd7a0@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/e6336aebd7a00f303087c3eb160959c627e9a21f
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/XStatic-asciinema-player/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/XStatic-asciinema-player/default.nix b/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
index ece7814f6304..bf5266c20ed0 100644
--- a/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
+++ b/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "XStatic-asciinema-player";
-  version = "1.0.0";
+  version = "2.6.1.1";
 
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "cb11ad0d43deff3a1c3690c74f0c731cff5b862c73339df2edd91133e1496fbc";
+    sha256 = "c80e960b4ebb4adf360e6e92b5a08a756ad106198d7a6b307ad20ef22a1d7dcc";
   };
 
   doCheck = false; # pypi version doesn't include tests
