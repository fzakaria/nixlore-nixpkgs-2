From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocksdb: 7.0.1 -> 7.0.2
Date: Sat, 12 Mar 2022 20:43:43 +0000
Message-ID: <163898.patch.32d9914a6783@nixpkgs.nixlore.dev>
In-Reply-To: <163898@nixpkgs.nixlore.dev>
References: <163898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163898/commits/32d9914a6783b8183fd724f12b460ffcf66213a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/facebook/rocksdb/releases/tag/v7.0.2
---
 pkgs/development/libraries/rocksdb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index b8ce31f9ccfc..ec32af08ff27 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
-, fetchpatch
 , cmake
 , ninja
 , bzip2
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rocksdb";
-  version = "7.0.1";
+  version = "7.0.2";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-L6FiE/X4UQrOhr6N5WJZCTZxW2WcGX67nbfHj4QkHd4=";
+    sha256 = "sha256-m2rhp26WHgyOJGSF9RGcvg6Jtj6w35sWoe76I1GG8yw=";
   };
 
   nativeBuildInputs = [ cmake ninja ];
