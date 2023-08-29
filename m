From: "MGlolenstine" <mglolenstine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-jlink: 766 -> 792b
Date: Tue, 29 Aug 2023 12:24:46 +0000
Message-ID: <252137.patch.52023a947fe0@nixpkgs.nixlore.dev>
In-Reply-To: <252137@nixpkgs.nixlore.dev>
References: <252137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252137/commits/52023a947fe0e813928154f056b0b8b9247afa78
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/segger-jlink/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
index 15ddbbc880980..38962ba964f29 100755
--- a/pkgs/development/tools/misc/segger-jlink/default.nix
+++ b/pkgs/development/tools/misc/segger-jlink/default.nix
@@ -12,25 +12,25 @@ let
   supported = {
     x86_64-linux = {
       name = "x86_64";
-      sha256 = "90aa7e4f5eae6e60fd41978111b3ff124ba0269562d0d0ec3110d3cb4bb51fe2";
+      sha256 = "sha256-7+85/uiOyKKwmV2jZQsUy/RASa5AOHqLyW2Azbkg6DY=";
     };
     i686-linux = {
       name = "i386";
-      sha256 = "18aea42cd17591cada78af7cba0f94a9d851e9d29995b6c8e1e7033d0af35d1c";
+      sha256 = "sha256-o6deenN4UbzsXx7lMqWGHpqVeik4dZBDnjxKZUBDIKY=";
     };
     aarch64-linux = {
       name = "arm64";
-      sha256 = "db410c1df80748827b4e25ff3abceee29e28305a0a7e30e4e39bb5c7e32f1aa2";
+      sha256 = "sha256-mo1J+cW1GBi7Hkh5Idm6cSA+kEsDZ3BQyURiEnFtTcU=";
     };
     armv7l-linux = {
       name = "arm";
-      sha256 = "abcdaf44aeb2ad4e769709ec4fe971e259b23d297a98f58199c7bdf26db82e84";
+      sha256 = "sha256-XAA1WECrzrRYRZrF7DGE7LzIWP6BS1J2qyYoJJnAVkA=";
     };
   };
 
   platform = supported.${stdenv.system} or (throw "unsupported platform ${stdenv.system}");
 
-  version = "766";
+  version = "792b";
 
   url = "https://www.segger.com/downloads/jlink/JLink_Linux_V${version}_${platform.name}.tgz";
 
