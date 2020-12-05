From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_zoom-us:_5.4.53350.1027_=E2=86=92_5.4.56259.1207?=
Date: Sat, 05 Dec 2020 14:14:22 +0000
Message-ID: <105979.patch.4c6f0d6348ef@nixpkgs.nixlore.dev>
In-Reply-To: <105979@nixpkgs.nixlore.dev>
References: <105979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105979/commits/4c6f0d6348ef0ffecfa68b7c62e7ccd7aaee8399
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix        | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index 887e3f458bc4..efc7cee574ff 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -16,11 +16,11 @@ assert pulseaudioSupport -> libpulseaudio != null;
 let
   inherit (stdenv.lib) concatStringsSep makeBinPath optional;
 
-  version = "5.4.53350.1027";
+  version = "5.4.56259.1207";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${version}/zoom_x86_64.tar.xz";
-      sha256 = "11va3px42y81bwy10mxm7mk0kf2sni9gwb422pq9djck2dgchw5x";
+      sha256 = "23D1Fq5Crr5ityfwZzg8JyNrPI2rEhxEQcdkRGZSKTo=";
     };
   };
 
@@ -59,7 +59,6 @@ in mkDerivation {
         "timezones"
         "translations"
         "version.txt"
-        "zcacert.pem"
         "zoom"
         "zoom.sh"
         "zopen"
