From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python310Packages.bugwarrior: Enable more tests
Date: Tue, 16 Aug 2022 08:45:52 +0000
Message-ID: <186915.patch.c0336aa6d3c6@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/c0336aa6d3c6fd5c6b743a13a364fb110960c151
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bugwarrior/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index a1d21927290f..8217153194d7 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -25,6 +25,8 @@
 , megaplan
 , pypandoc
 , python-debianbts
+, typing-extensions
+, pyac
 }:
 
 buildPythonPackage rec {
@@ -47,6 +49,7 @@ buildPythonPackage rec {
     keyring
     lockfile
     offtrac
+    pyac
     pycurl
     pypandoc
     python-dateutil
@@ -64,6 +67,7 @@ buildPythonPackage rec {
     megaplan
     pytestCheckHook
     responses
+    typing-extensions
   ];
 
   preCheck = ''
