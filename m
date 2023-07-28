From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] spirv-tools: 2023.3.rc1 -> unstable-2023-07-28
Date: Fri, 28 Jul 2023 20:56:20 +0000
Message-ID: <245954.patch.a374cb3b6570@nixpkgs.nixlore.dev>
In-Reply-To: <245954@nixpkgs.nixlore.dev>
References: <245954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245954/commits/a374cb3b65700974ef051e9f2fbfaf3de340a2db
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/SPIRV-Tools/compare/v2023.3.rc1...e68fe9be4e6ca63097ac4305d7552ad29afd5004
---
 pkgs/development/tools/spirv-tools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
index 63ff07b4ce54..8b078cc387da 100644
--- a/pkgs/development/tools/spirv-tools/default.nix
+++ b/pkgs/development/tools/spirv-tools/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, cmake, python3, spirv-headers }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "spirv-tools";
-  version = "2023.3.rc1";
+  version = "unstable-2023-07-28";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "v${version}";
-    hash = "sha256-HV7jNvgTRRGnhurtT5pf5f5gzUOmr3iWNcDc8TE4ICQ=";
+    rev = "e68fe9be4e6ca63097ac4305d7552ad29afd5004";
+    hash = "sha256-mjtOCjSNtrEThvAJwYXpWhj7qppEx0wDkZe2UxAs8zk=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
