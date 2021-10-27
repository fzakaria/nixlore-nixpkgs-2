From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.django-js-asset: 1.2.2 -> unstable-2021-06-07
Date: Wed, 27 Oct 2021 09:52:14 +0000
Message-ID: <143112.patch.3ef1fefd0a95@nixpkgs.nixlore.dev>
In-Reply-To: <143112@nixpkgs.nixlore.dev>
References: <143112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143112/commits/3ef1fefd0a951af8e960a207cf57501df0f2df9a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release is not compatible with Django 3.2 and tests are failing.
---
 pkgs/development/python-modules/django-js-asset/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-js-asset/default.nix b/pkgs/development/python-modules/django-js-asset/default.nix
index 8e189bf8a0b1..e7001d15a9a4 100644
--- a/pkgs/development/python-modules/django-js-asset/default.nix
+++ b/pkgs/development/python-modules/django-js-asset/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "django-js-asset";
-  version = "1.2.2";
+  version = "unstable-2021-06-07";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "matthiask";
     repo = pname;
-    rev = version;
-    sha256 = "0viygwdz9i0ra6bz3z4w7h94qc7q134aq7bd4x2qwwhm84qmrip4";
+    rev = "a186aa0b5721ca95da6cc032a2fb780a152f581b";
+    sha256 = "141zxng0wwxalsi905cs8pdppy3ad717y3g4fkdxw4n3pd0fjp8r";
   };
 
   propagatedBuildInputs = [
