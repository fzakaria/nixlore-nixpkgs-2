From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.zipp: fix cross compile
Date: Thu, 30 Jun 2022 02:21:11 +0000
Message-ID: <179661.patch.50ce201b16ae@nixpkgs.nixlore.dev>
In-Reply-To: <179661@nixpkgs.nixlore.dev>
References: <179661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179661/commits/50ce201b16aec49c333335d5dbacd5a61c81ad69
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zipp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zipp/default.nix b/pkgs/development/python-modules/zipp/default.nix
index ba3ea107ea02..c58c42abf9f6 100644
--- a/pkgs/development/python-modules/zipp/default.nix
+++ b/pkgs/development/python-modules/zipp/default.nix
@@ -4,6 +4,7 @@
 , func-timeout
 , jaraco_itertools
 , pythonOlder
+, setuptools
 , setuptools-scm
 }:
 
@@ -20,6 +21,7 @@ let zipp = buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    setuptools
     setuptools-scm
   ];
 
