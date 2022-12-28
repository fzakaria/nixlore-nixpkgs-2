From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] curaengine: Reformat library lists
Date: Wed, 28 Dec 2022 16:18:43 +0000
Message-ID: <208124.patch.5e40f38e293b@nixpkgs.nixlore.dev>
In-Reply-To: <208124@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124/commits/5e40f38e293b5321bf150fd9303f7a134306c1e1
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/curaengine/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index 085fcab1475c..e92afab7c8e8 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libarcus, stb, protobuf }:
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, libarcus
+, stb
+, protobuf
+}:
 
 stdenv.mkDerivation rec {
   pname = "curaengine";
@@ -12,7 +19,11 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ libarcus stb protobuf ];
+  buildInputs = [
+    libarcus
+    stb
+    protobuf
+  ];
 
   cmakeFlags = [ "-DCURA_ENGINE_VERSION=${version}" ];
 
