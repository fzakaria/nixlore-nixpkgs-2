From: "Sebastiaan-Alvarez-Rodriguez" <sebastiaanalva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Removed leftovers
Date: Sun, 15 Jan 2023 00:17:10 +0000
Message-ID: <210794.patch.cd7cda3168ca@nixpkgs.nixlore.dev>
In-Reply-To: <210794@nixpkgs.nixlore.dev>
References: <210794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210794/commits/cd7cda3168ca680a74659d4a55a261ff6b493bfb
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-nonefield/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-nonefield/default.nix b/pkgs/development/python-modules/django-nonefield/default.nix
index 299aeddd046e..5944ae9f5c75 100644
--- a/pkgs/development/python-modules/django-nonefield/default.nix
+++ b/pkgs/development/python-modules/django-nonefield/default.nix
@@ -6,7 +6,6 @@
 # Build
 , buildPythonPackage
 , fetchPypi
-, wheel
 }:
 
 buildPythonPackage rec {
@@ -22,7 +21,6 @@ buildPythonPackage rec {
     django
     django-nine
     unidecode
-    wheel
   ];
 
   # No tests
