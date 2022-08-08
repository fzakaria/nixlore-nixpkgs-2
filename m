From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deploy-rs: 2022-05-26 -> 2022-08-05
Date: Mon, 08 Aug 2022 12:50:29 +0000
Message-ID: <185661.patch.76889bfa9fa2@nixpkgs.nixlore.dev>
In-Reply-To: <185661@nixpkgs.nixlore.dev>
References: <185661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185661/commits/76889bfa9fa296a47892eacfb4e82cfcff296938
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/serokell/deploy-rs/compare/184349d8149436748986d1bdba087e4149e9c160...41f15759dd8b638e7b4f299730d94d5aa46ab7eb
---
 pkgs/tools/package-management/deploy-rs/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/deploy-rs/default.nix b/pkgs/tools/package-management/deploy-rs/default.nix
index d763b370603d..63c70facb91a 100644
--- a/pkgs/tools/package-management/deploy-rs/default.nix
+++ b/pkgs/tools/package-management/deploy-rs/default.nix
@@ -1,17 +1,17 @@
 { stdenv, lib, fetchFromGitHub, rustPlatform, CoreServices, SystemConfiguration }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "deploy-rs-unstable";
-  version = "2022-05-26";
+  pname = "deploy-rs";
+  version = "unstable-2022-08-05";
 
   src = fetchFromGitHub {
     owner = "serokell";
     repo = "deploy-rs";
-    rev = "184349d8149436748986d1bdba087e4149e9c160";
-    sha256 = "sha256-kJ0ENmnQJ4qL2FeYKZba9kvv1KmIuB3NVpBwMeI7AJQ=";
+    rev = "41f15759dd8b638e7b4f299730d94d5aa46ab7eb";
+    sha256 = "sha256-1ZxuK67TL29YLw88vQ18Y2Y6iYg8Jb7I6/HVzmNB6nM=";
   };
 
-  cargoHash = "sha256-Ocb1kwNDfODGceCaCJ16CTGGTxIQacgHQ3I6HIR/EUo=";
+  cargoHash = "sha256-IXmcpYcWmTGBVNwNCk1TMDOcLxkZytlEIILknUle3Rg=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ CoreServices SystemConfiguration ];
 
