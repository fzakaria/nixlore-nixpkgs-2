From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django_modelcluster: 5.2 -> 5.3
Date: Sat, 12 Mar 2022 15:52:06 +0000
Message-ID: <163861.patch.94162846d484@nixpkgs.nixlore.dev>
In-Reply-To: <163861@nixpkgs.nixlore.dev>
References: <163861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163861/commits/94162846d484f21f4bbab61af6fa79cdb9fb0cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django_modelcluster/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django_modelcluster/default.nix b/pkgs/development/python-modules/django_modelcluster/default.nix
index fc0d0e0921b4..a111bd291558 100644
--- a/pkgs/development/python-modules/django_modelcluster/default.nix
+++ b/pkgs/development/python-modules/django_modelcluster/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "django-modelcluster";
-  version = "5.2";
+  version = "5.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "e541a46a0a899ef4778a4708be22e71cac3efacc09a6ff44bc065c5c9194c054";
+    sha256 = "sha256-A0fNyssZoQeO5WzD5tVBO6J7ilkAcQxTu5K12P84Gc0=";
   };
 
   disabled = pythonOlder "3.5";
