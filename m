From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/64] pynac: fix the broken grammar in longDescription
Date: Thu, 12 May 2022 06:17:36 +0000
Message-ID: <172663.patch.a9daff93e56d@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/a9daff93e56d71b16c7a106e4a6eda9b068ea489
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I based my correction on the information on http://pynac.org/
---
 pkgs/applications/science/math/pynac/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/pynac/default.nix b/pkgs/applications/science/math/pynac/default.nix
index 48c8e039a705..6c88aaae02f6 100644
--- a/pkgs/applications/science/math/pynac/default.nix
+++ b/pkgs/applications/science/math/pynac/default.nix
@@ -45,10 +45,10 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "Python is Not a CAS -- modified version of Ginac";
+    description = "Python is Not a CAS -- modified version of GiNaC";
     longDescription = ''
-      Pynac -- "Python is Not a CAS" is a modified version of Ginac that
-      replaces the dependency of GiNaC on CLN by a dependency instead of Python.
+      Pynac -- "Python is Not a CAS" is a modified version of GiNaC that
+      depends on Sage rather than CLN to provide the operations on numerical types.
       It is a lite version of GiNaC as well, not implementing all the features
       of the full GiNaC, and it is *only* meant to be used as a Python library.
     '';
