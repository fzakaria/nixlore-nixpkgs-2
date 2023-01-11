From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-scim2: fix use of deprecated aliases
Date: Wed, 11 Jan 2023 12:24:30 +0000
Message-ID: <210196.patch.b32949cccaf7@nixpkgs.nixlore.dev>
In-Reply-To: <210196@nixpkgs.nixlore.dev>
References: <210196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210196/commits/b32949cccaf7ffe57af8b785b8efd2c5209fc556
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-scim2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-scim2/default.nix b/pkgs/development/python-modules/django-scim2/default.nix
index 041030a23259..585ea9aced1c 100644
--- a/pkgs/development/python-modules/django-scim2/default.nix
+++ b/pkgs/development/python-modules/django-scim2/default.nix
@@ -4,10 +4,10 @@
 
 # propagates
 , django
-, dateutil
+, python-dateutil
 , scim2-filter-parser
 , gssapi
-, ldap
+, python-ldap
 , sssd
 
 # tests
@@ -28,10 +28,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     django
-    dateutil
+    python-dateutil
     scim2-filter-parser
     gssapi
-    ldap
+    python-ldap
     sssd
   ];
 
