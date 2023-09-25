From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] borgbackup: 1.2.4 -> 1.2.6
Date: Mon, 25 Sep 2023 16:31:49 +0000
Message-ID: <257289.patch.ba9c9bae6226@nixpkgs.nixlore.dev>
In-Reply-To: <257289@nixpkgs.nixlore.dev>
References: <257289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257289/commits/ba9c9bae6226fdccf4f06ac5395ad62ca97bc007
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/borgbackup/borg/blob/1.2.6/docs/changes.rst#version-125-2023-08-30
https://github.com/borgbackup/borg/blob/1.2.6/docs/changes.rst#version-126-2023-08-31
(cherry picked from commit 2bea2ad23b89dad5e760a0dad6465a3b5fbe2eed)
---
 pkgs/tools/backup/borgbackup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index d565c81ab72a..f8cc63945426 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -15,12 +15,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "borgbackup";
-  version = "1.2.4";
+  version = "1.2.6";
   format = "pyproject";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    hash = "sha256-pL1U6UaegbejCmcRQjEVq8gY2c2ETsscoOYQS8U3Tag=";
+    hash = "sha256-t6b48IYDnu7HkHC5FPPGUe1/NhLJZTdK+RDSd8eiE50=";
   };
 
   postPatch = ''
