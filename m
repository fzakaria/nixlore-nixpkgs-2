From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/git-filter-repo/default.nix
Date: Fri, 25 Sep 2020 17:47:15 +0000
Message-ID: <98773.patch.9412a2fe3715@nixpkgs.nixlore.dev>
In-Reply-To: <98773@nixpkgs.nixlore.dev>
References: <98773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98773/commits/9412a2fe37157122d5c19881c4300b77f4f5f697
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/git-filter-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index 2f327d651d80..2029b3b3c634 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, setuptools_scm, click }:
+{ lib, buildPythonPackage, fetchPypi, isPy27, setuptools_scm, click }:
 
 buildPythonPackage rec {
   pname = "git-filter-repo";
