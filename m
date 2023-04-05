From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.openai-triton: alphabetize inputs
Date: Wed, 05 Apr 2023 23:07:45 +0000
Message-ID: <224898.patch.6ef1fccd3484@nixpkgs.nixlore.dev>
In-Reply-To: <224898@nixpkgs.nixlore.dev>
References: <224898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224898/commits/6ef1fccd3484fac6ca57ecc8831119807ce1961f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openai-triton/default.nix  | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index 429b6f324448..375857455903 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -1,26 +1,26 @@
-{ lib
+{ addOpenGLRunpath
 , buildPythonPackage
-, python
-, fetchpatch
-, fetchFromGitHub
-, addOpenGLRunpath
 , cmake
 , config
 , cudaPackages ? { }
 , cudaSupport ? config.cudaSupport or false
-, llvmPackages
-, pybind11
+, fetchFromGitHub
+, fetchpatch
+, filelock
 , gtest
-, zlib
-, ncurses
+, lib
 , libxml2
 , lit
-, filelock
-, torchWithRocm
+, llvmPackages
+, ncurses
+, pkgsTargetTarget
+, pybind11
 , pytest
 , pytestCheckHook
+, python
 , pythonRelaxDepsHook
-, pkgsTargetTarget
+, torchWithRocm
+, zlib
 }:
 
 let
