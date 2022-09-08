From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove dropped dependency
Date: Thu, 08 Sep 2022 14:57:48 +0000
Message-ID: <190349.patch.7b0e5ec5d888@nixpkgs.nixlore.dev>
In-Reply-To: <190349@nixpkgs.nixlore.dev>
References: <190349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190349/commits/7b0e5ec5d88835e9d5524d7048f1030acdabee15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythonfinder/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythonfinder/default.nix b/pkgs/development/python-modules/pythonfinder/default.nix
index 1d13b657233f..64879d01969f 100644
--- a/pkgs/development/python-modules/pythonfinder/default.nix
+++ b/pkgs/development/python-modules/pythonfinder/default.nix
@@ -6,7 +6,6 @@
 , attrs
 , cached-property
 , click
-, six
 , packaging
 , pytest-cov
 , pytest-timeout
@@ -28,7 +27,6 @@ buildPythonPackage rec {
     attrs
     cached-property
     click
-    six
     packaging
   ];
 
