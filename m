From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pytest-astropy-header: remove extra arguments
Date: Tue, 27 Sep 2022 18:28:19 +0000
Message-ID: <193223.patch.bf012b5f4875@nixpkgs.nixlore.dev>
In-Reply-To: <193223@nixpkgs.nixlore.dev>
References: <193223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193223/commits/bf012b5f48753331f6ee31023299451395215761
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-astropy-header/default.nix          | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-astropy-header/default.nix b/pkgs/development/python-modules/pytest-astropy-header/default.nix
index 3aa079b72b2d..4d95058b9354 100644
--- a/pkgs/development/python-modules/pytest-astropy-header/default.nix
+++ b/pkgs/development/python-modules/pytest-astropy-header/default.nix
@@ -6,11 +6,7 @@
 , pytest-cov
 , pytestCheckHook
 , numpy
-, astropy
-, scipy
 , setuptools-scm
-, h5py
-, scikitimage
 }:
 
 buildPythonPackage rec {
