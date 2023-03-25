From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python310Packages.django-compression-middleware:_0.?= =?utf-8?q?4.2_=E2=86=92_0.5.0?=
Date: Sat, 25 Mar 2023 10:27:54 +0000
Message-ID: <223044.patch.6f81910b7190@nixpkgs.nixlore.dev>
In-Reply-To: <223044@nixpkgs.nixlore.dev>
References: <223044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223044/commits/6f81910b71906a979580ffd33b51b5fc704aa9d2
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-compression-middleware/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-compression-middleware/default.nix b/pkgs/development/python-modules/django-compression-middleware/default.nix
index 7857ae74834b..c26ee8434dd8 100644
--- a/pkgs/development/python-modules/django-compression-middleware/default.nix
+++ b/pkgs/development/python-modules/django-compression-middleware/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "django-compression-middleware";
-  version = "0.4.2";
+  version = "0.5.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cdS80JVGz4h4MVCsZGfrQWhZlTR3Swm4Br4wFxOcKVs=";
+    hash = "sha256-DfUPEtd0ZZq8i7yI5MeU8nhajxHzC1uyZ8MUuF2UG3M=";
   };
 
   propagatedBuildInputs = [
