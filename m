From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] curaengine: Reformat library lists
Date: Sat, 28 May 2022 20:22:21 +0000
Message-ID: <175191.patch.5876cd1b78d5@nixpkgs.nixlore.dev>
In-Reply-To: <175191@nixpkgs.nixlore.dev>
References: <175191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175191/commits/5876cd1b78d5cbf808e2120bc7cb401fd24b0fd6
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
 
