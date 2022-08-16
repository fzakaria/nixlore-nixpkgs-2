From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python310Packages.bugwarrior: Enable more tests
Date: Tue, 16 Aug 2022 08:45:48 +0000
Message-ID: <186915.patch.b5b347f1a870@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/b5b347f1a870e7a713147aafb7127b5684f6965a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bugwarrior/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 2fa587bced50..a1d21927290f 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -24,7 +24,7 @@
 , responses
 , megaplan
 , pypandoc
-, debianbts
+, python-debianbts
 }:
 
 buildPythonPackage rec {
@@ -40,7 +40,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     bugzilla
     click
-    debianbts
     dogpile-cache
     future
     jinja2
@@ -51,6 +50,7 @@ buildPythonPackage rec {
     pycurl
     pypandoc
     python-dateutil
+    python-debianbts
     pytz
     pyxdg
     requests
