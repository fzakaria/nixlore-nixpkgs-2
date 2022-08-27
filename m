From: "tpdcl" <77207249+tpdcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] FAHClient: 7.6.13 -> 7.6.21
Date: Sat, 27 Aug 2022 09:09:23 +0000
Message-ID: <188476.patch.446cbc4e4252@nixpkgs.nixlore.dev>
In-Reply-To: <188476@nixpkgs.nixlore.dev>
References: <188476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188476/commits/446cbc4e4252435a485f7a1c3ff5a807b7b9ec41
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time also in master so it can get in unstable
---
 pkgs/applications/science/misc/foldingathome/client.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
index 6ebc72cc7da4..47a86fa2aeaf 100644
--- a/pkgs/applications/science/misc/foldingathome/client.nix
+++ b/pkgs/applications/science/misc/foldingathome/client.nix
@@ -10,7 +10,7 @@
 }:
 let
   majMin = lib.versions.majorMinor version;
-  version = "7.6.13";
+  version = "7.6.21";
 
   fahclient = stdenv.mkDerivation rec {
     inherit version;
@@ -18,7 +18,7 @@ let
 
     src = fetchurl {
       url = "https://download.foldingathome.org/releases/public/release/fahclient/debian-stable-64bit/v${majMin}/fahclient_${version}_amd64.deb";
-      sha256 = "1j2cnsyassvifp6ymwd9kxwqw09hks24834gf7nljfncyy9g4g0i";
+      sha256 = "2827f05f1c311ee6c7eca294e4ffb856c81957e8f5bfc3113a0ed27bb463b094";
     };
 
     nativeBuildInputs = [
