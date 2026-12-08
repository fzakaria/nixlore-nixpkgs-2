From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dart-bin: 3.14.0 -> 3.14.3
Date: Tue, 08 Dec 2026 16:35:04 +0000
Message-ID: <599480.patch.d7d5c54c69fe@nixpkgs.nixlore.dev>
In-Reply-To: <599480@nixpkgs.nixlore.dev>
References: <599480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599480/commits/d7d5c54c69fec092e13b72daf8404088064d936f
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index a410c23a2de2..88927f917d28 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dart";
-  version = "3.14.0";
+  version = "3.14.3";
 
   src =
     let
@@ -25,10 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
         aarch64-darwin = "macos-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-kPf9df4h4WQ3d434gvKAkQ2bvUgJyQAk8h3oJDXd7R0=";
-        aarch64-linux = "sha256-K7mhlBjO2Nn1zJ5/qi3LvH3JOIKyh7jNjbhZ76GRyIg=";
-        riscv64-linux = "sha256-xv/dbLYKIxYR7keqOtdE82lJ93YYw2rcHLulh3BQ6vU=";
-        aarch64-darwin = "sha256-hM5+UPGKck1qKbM69cShaxYOn7ZGIuEtV1s8njQgUJs=";
+        x86_64-linux = "sha256-ZI696WKqszQJnctfm7vOfFjnuJo0OuiygpDJcjv6vgI=";
+        aarch64-linux = "sha256-1GF5dmj1RF0o7zHy1QCthRSY3e91oYDLPeyl56Lfbpo=";
+        riscv64-linux = "sha256-SdIdJYeQj69MD8waL3eaYlmQfA/S9GuRTZOFcDiU43Q=";
+        aarch64-darwin = "sha256-iC2yfl92qy96QN7jaIRUO9alomv4XTVTh/8lq3TueEQ=";
       };
     in
     fetchurl {
