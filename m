From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-authentication-service: 1.30.0 -> 1.31.0
Date: Sun, 13 Dec 2026 03:10:04 +0000
Message-ID: <601653.patch.c94f3dc77789@nixpkgs.nixlore.dev>
In-Reply-To: <601653@nixpkgs.nixlore.dev>
References: <601653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601653/commits/c94f3dc777890882564a02fbbd2bcbe601375baf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/element-hq/matrix-authentication-service/releases/tag/v1.31.0
(cherry picked from commit d39906f12d05c501c268f84dee8346e74b1fbdce)
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index c3965f8d9851..01b33f34612e 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -22,18 +22,18 @@ let
 in
 rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "matrix-authentication-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ArdXvBK9E1FEbnY/5p/P5F270hll9frk70QInGWEYmM=";
+    hash = "sha256-GVM50gLyyj9izDaWiS7erxg6O2sv/Qoi8cmInO6Zn0k=";
   };
 
   patches = [ ./remove-runtime.patch ];
 
-  cargoHash = "sha256-D6ZcgD6aq00kwcC2OPV2Axwion2366Tnpc40R45WN68=";
+  cargoHash = "sha256-KRzsor4o6Zt7tdvRU9uT4X5+8Ijy+PSdURh2mENE628=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -44,7 +44,7 @@ rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-3p9VzPWxU/Hqw+OeIfehuzhOJ6TZfO9wSMfAjttPxGQ=";
+    hash = "sha256-iEg+1c6/nGZZyBRBsKJMoKp9DoHMhSu6PlPJ9fdS5Jk=";
   };
 
   pnpmRoot = "frontend";
