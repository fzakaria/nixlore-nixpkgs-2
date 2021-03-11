From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 7.5.4 -> 7.6.0
Date: Thu, 11 Mar 2021 13:45:17 +0000
Message-ID: <115934.patch.ab88c63cc3ca@nixpkgs.nixlore.dev>
In-Reply-To: <115934@nixpkgs.nixlore.dev>
References: <115934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115934/commits/ab88c63cc3ca9b9e6a00ef8d2acd871e2aa490a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flyway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/flyway/default.nix b/pkgs/development/tools/flyway/default.nix
index f581806433f6..008f0f898682 100644
--- a/pkgs/development/tools/flyway/default.nix
+++ b/pkgs/development/tools/flyway/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchurl, jre_headless, makeWrapper }:
   let
-    version = "7.5.4";
+    version = "7.6.0";
   in
     stdenv.mkDerivation {
       pname = "flyway";
       inherit version;
       src = fetchurl {
         url = "https://repo1.maven.org/maven2/org/flywaydb/flyway-commandline/${version}/flyway-commandline-${version}.tar.gz";
-        sha256 = "sha256-WU8j1NSf2KfA/HJWFtMLOZ3t5nxW4sU713e6qEEhZ0I=";
+        sha256 = "sha256-2wFDTBkxhBeam7f2Ic1Tgm3Yt8fCch4XmUqcnw90Bb0=";
       };
       nativeBuildInputs = [ makeWrapper ];
       dontBuild = true;
