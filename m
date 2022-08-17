From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.nbconvert: 6.5.0 -> 6.5.3
Date: Wed, 17 Aug 2022 17:12:45 +0000
Message-ID: <187151.patch.2ee664dbd926@nixpkgs.nixlore.dev>
In-Reply-To: <187151@nixpkgs.nixlore.dev>
References: <187151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187151/commits/2ee664dbd92694bbcfa8c4fa582909cc9c0b3056
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbconvert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
index df01318a6ea1..82d3aad69626 100644
--- a/pkgs/development/python-modules/nbconvert/default.nix
+++ b/pkgs/development/python-modules/nbconvert/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "nbconvert";
-  version = "6.5.0";
+  version = "6.5.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ij5G4nq+hZa4rtVDAfrbukM7f/6oGWpo/Xsf9Qnu6Z0=";
+    hash = "sha256-EO1pPEz9PGNYPIfKXDovbth0FFEDWV84JO/Mjfy3Uiw=";
   };
 
   # Add $out/share/jupyter to the list of paths that are used to search for
