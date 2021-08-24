From: "ostylk" <ostylk@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fasteners: added longDescription meta attribute
Date: Tue, 24 Aug 2021 10:48:09 +0000
Message-ID: <135543.patch.86276be22468@nixpkgs.nixlore.dev>
In-Reply-To: <135543@nixpkgs.nixlore.dev>
References: <135543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135543/commits/86276be224689f058d208a2f1df0dc44bb3dc822
X-GitHub-Login: ostylk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gytis Ivaskevicius <gytis02.21@gmail.com>
---
 pkgs/development/python-modules/fasteners/2.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fasteners/2.nix b/pkgs/development/python-modules/fasteners/2.nix
index e55f89f05906..d48db2422000 100644
--- a/pkgs/development/python-modules/fasteners/2.nix
+++ b/pkgs/development/python-modules/fasteners/2.nix
@@ -32,6 +32,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "A python package that provides useful locks";
+    longDescription = ''
+      Python standard library provides a lock for threads (both a reentrant one, and a non-reentrant one, see below). Fasteners extends this, and provides a lock for processes, as well as Reader Writer locks for both threads and processes.
+    '';
     homepage = "https://github.com/harlowja/fasteners";
     license = licenses.asl20;
   };
