From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] spirv-headers: 1.3.250.0 -> unstable-2023-07-21
Date: Fri, 28 Jul 2023 20:56:25 +0000
Message-ID: <245954.patch.45257e58bd26@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954/commits/45257e58bd26b2e5b2cc933ebcfece5429249e0a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Headers/compare/sdk-1.3.250.0...51b106461707f46d962554efe1bf56dee28958a3
---
 pkgs/development/libraries/spirv-headers/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
index dc85ac20bf6a..a60e971a9221 100644
--- a/pkgs/development/libraries/spirv-headers/default.nix
+++ b/pkgs/development/libraries/spirv-headers/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, cmake }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "spirv-headers";
-  version = "1.3.250.0";
+  version = "unstable-2023-07-21";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "sdk-${version}";
-    hash = "sha256-5mVcbOAuzux/Yuo0NMwZRTsdQr46UxjrtMhT5mPHyCQ=";
+    rev = "51b106461707f46d962554efe1bf56dee28958a3";
+    hash = "sha256-b+GA2Wo+kgxZWqaqjwSuvScxux5SzHYh8OsXe/3MmUk=";
   };
 
   nativeBuildInputs = [ cmake ];
