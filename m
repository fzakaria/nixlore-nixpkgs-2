From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli-unstable: 5.0.0-2020-02-04 -> 5.0.0-2020-11-04
Date: Thu, 05 Nov 2020 09:57:01 +0000
Message-ID: <102880.patch.f67b2b6f5cd7@nixpkgs.nixlore.dev>
In-Reply-To: <102880@nixpkgs.nixlore.dev>
References: <102880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102880/commits/f67b2b6f5cd7a36732740e80171bb895c187ed2f
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes elm code generation for request query params.
---
 pkgs/tools/networking/openapi-generator-cli/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/openapi-generator-cli/unstable.nix b/pkgs/tools/networking/openapi-generator-cli/unstable.nix
index f5d71fb8e85b..c2b0b5605fa6 100644
--- a/pkgs/tools/networking/openapi-generator-cli/unstable.nix
+++ b/pkgs/tools/networking/openapi-generator-cli/unstable.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, jre, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  version = "5.0.0-2020-02-04";
+  version = "5.0.0-2020-11-04";
   pname = "openapi-generator-cli";
 
   jarfilename = "${pname}-${version}.jar";
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://oss.sonatype.org/content/repositories/snapshots/org/openapitools/openapi-generator-cli/5.0.0-SNAPSHOT/openapi-generator-cli-5.0.0-20200204.091421-37.jar";
-    sha256 = "0swv976fcr2z8g53avr0r706c31xacb2dlnl8b4c8mzmi49byy7k";
+    url = "https://oss.sonatype.org/content/repositories/snapshots/org/openapitools/openapi-generator-cli/5.0.0-SNAPSHOT/openapi-generator-cli-5.0.0-20201104.185152-853.jar";
+    sha256 = "1g3wkzj6bavdagbmrg9j6nryawxphplvi5mw0zpdqy3jjb1d8z6q";
   };
 
   phases = [ "installPhase" ];
