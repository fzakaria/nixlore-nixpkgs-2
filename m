From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python38Packages.django_reversion: 3.0.9 -> 4.0.0
Date: Wed, 18 Aug 2021 13:15:43 +0000
Message-ID: <134655.patch.2c6642ddc406@nixpkgs.nixlore.dev>
In-Reply-To: <134655@nixpkgs.nixlore.dev>
References: <134655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134655/commits/2c6642ddc406f6cf5dae9549a2a7fa243cb89207
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django_reversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django_reversion/default.nix b/pkgs/development/python-modules/django_reversion/default.nix
index 6de1ce64328b..c470c863dfd6 100644
--- a/pkgs/development/python-modules/django_reversion/default.nix
+++ b/pkgs/development/python-modules/django_reversion/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "django-reversion";
-  version = "3.0.9";
+  version = "4.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "a5af55f086a3f9c38be2f049c251e06005b9ed48ba7a109473736b1fc95a066f";
+    sha256 = "ad6d714b4b9b824e22b88d47201cc0f74b5c4294c8d4e1f8d7ac7c3631ef3188";
   };
 
   # tests assume the availability of a mysql/postgresql database
