From: "Lancelot SIX" <lsix@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django3Packages.django: 3.1.5 -> 3.1.6
Date: Sat, 06 Feb 2021 10:33:43 +0000
Message-ID: <112122.patch.8f83eca2342f@nixpkgs.nixlore.dev>
In-Reply-To: <112122@nixpkgs.nixlore.dev>
References: <112122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112122/commits/8f83eca2342f3a92e8bc39c451daab16b9ee2347
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://docs.djangoproject.com/en/3.1/releases/3.1.6/ for
information
---
 pkgs/development/python-modules/django/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/3.nix b/pkgs/development/python-modules/django/3.nix
index 2444146e8374..be4ed9a6d45c 100644
--- a/pkgs/development/python-modules/django/3.nix
+++ b/pkgs/development/python-modules/django/3.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "Django";
-  version = "3.1.5";
+  version = "3.1.6";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2d78425ba74c7a1a74b196058b261b9733a8570782f4e2828974777ccca7edf7";
+    sha256 = "19vb41v02hj01hh14zj753d44i7bxj3zpw8s2y8qc7rnicmldh66";
   };
 
   patches = lib.optional withGdal
