From: "Fabian Hauser" <fabian@fh2.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcamera: 0.0.1 -> 0.0.3
Date: Tue, 27 Dec 2022 17:25:48 +0000
Message-ID: <207987.patch.389e2645548d@nixpkgs.nixlore.dev>
In-Reply-To: <207987@nixpkgs.nixlore.dev>
References: <207987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207987/commits/389e2645548d0242289e53db526bf8d27e049f9f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcamera 0.0.3 has been released
https://git.libcamera.org/libcamera/libcamera.git/tag/?h=v0.0.3

(cherry picked from commit 6bc61dcece99643ffa44088a2f67c563a4333566)
---
 pkgs/development/libraries/libcamera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
index ff7cd7a193e3..d03783f2fd90 100644
--- a/pkgs/development/libraries/libcamera/default.nix
+++ b/pkgs/development/libraries/libcamera/default.nix
@@ -21,12 +21,12 @@
 
 stdenv.mkDerivation rec {
   pname = "libcamera";
-  version = "0.0.1";
+  version = "0.0.3";
 
   src = fetchgit {
     url = "https://git.libcamera.org/libcamera/libcamera.git";
     rev = "v${version}";
-    hash = "sha256-u5FnfXBCjwSp8QBrH8KIkVGV32/9pff41ZWjWXOwuMI=";
+    hash = "sha256-0/wvH07bJRKFwYnOARRJNzH8enIX3TNnWQnJdfpfvgE=";
   };
 
   postPatch = ''
