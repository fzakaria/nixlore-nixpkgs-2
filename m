From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-storage: fix build
Date: Sun, 31 Oct 2021 19:23:52 +0000
Message-ID: <144027.patch.244ad021020a@nixpkgs.nixlore.dev>
In-Reply-To: <144027@nixpkgs.nixlore.dev>
References: <144027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144027/commits/244ad021020acfadf01bae6787e45e9218cddd97
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove nonexistent disabledTestPath (likely due to merge conflict
between master and python-unstable)

The file is now the same as it is on master
---
 pkgs/development/python-modules/google-cloud-storage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/google-cloud-storage/default.nix b/pkgs/development/python-modules/google-cloud-storage/default.nix
index df6a16377b5e..5ad4c2a31f66 100644
--- a/pkgs/development/python-modules/google-cloud-storage/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage/default.nix
@@ -54,7 +54,6 @@ buildPythonPackage rec {
     "tests/system/test_bucket.py"
     "tests/system/test_fileio.py"
     "tests/system/test_kms_integration.py"
-    "tests/conformance/test_conformance.py" # requires docker
   ];
 
   preCheck = ''
