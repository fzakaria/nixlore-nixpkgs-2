From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python310Packages.bugwarrior: Enable more tests
Date: Tue, 16 Aug 2022 08:45:47 +0000
Message-ID: <186915.patch.ab49dea32f49@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/ab49dea32f49cc004a356b1aca975a0552055f34
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bugwarrior/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 613e0e8ffdce..2fa587bced50 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -23,6 +23,8 @@
 , pytestCheckHook
 , responses
 , megaplan
+, pypandoc
+, debianbts
 }:
 
 buildPythonPackage rec {
@@ -38,6 +40,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     bugzilla
     click
+    debianbts
     dogpile-cache
     future
     jinja2
@@ -46,6 +49,7 @@ buildPythonPackage rec {
     lockfile
     offtrac
     pycurl
+    pypandoc
     python-dateutil
     pytz
     pyxdg
