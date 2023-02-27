From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.django-cacheops: re-add six
Date: Mon, 27 Feb 2023 12:40:17 +0000
Message-ID: <218607.patch.c246d9af83c9@nixpkgs.nixlore.dev>
In-Reply-To: <218607@nixpkgs.nixlore.dev>
References: <218607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218607/commits/c246d9af83c959eb642998794d5791bd0a8e4522
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

six was removed in the current master and not 6.2
---
 pkgs/development/python-modules/django-cacheops/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
index 2e1a791ac4da..8122af7e28b9 100644
--- a/pkgs/development/python-modules/django-cacheops/default.nix
+++ b/pkgs/development/python-modules/django-cacheops/default.nix
@@ -7,6 +7,7 @@
 , pytest-django
 , pytestCheckHook
 , pythonOlder
+, six
 }:
 
 buildPythonPackage rec {
@@ -25,6 +26,7 @@ buildPythonPackage rec {
     django
     funcy
     redis
+    six
   ];
 
   nativeCheckInputs = [
