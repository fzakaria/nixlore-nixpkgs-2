From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.pyvex: 9.0.10281 -> 9.0.10339
Date: Tue, 26 Oct 2021 18:31:57 +0000
Message-ID: <143038.patch.38b3ee1d00da@nixpkgs.nixlore.dev>
In-Reply-To: <143038@nixpkgs.nixlore.dev>
References: <143038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143038/commits/38b3ee1d00dace3e072f2ce4ce4781be6aafcf4b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index dc5b7b332999..20e5b7a53365 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "pyvex";
-  version = "9.0.10281";
+  version = "9.0.10339";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-fa3VB/+z+1yt6uguJYH9/fj1QVV9PQuFWNyLHQhs0Oo=";
+    sha256 = "sha256-Rf3G5qFisb/rTRswqCCGJNjjFbjUhIgKgbbZwicUJDo=";
   };
 
   postPatch = lib.optionalString stdenv.isDarwin ''
