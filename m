From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_firefox:_sha{256,_512}_=E2=86=92_hash?=
Date: Sat, 16 Sep 2023 18:36:11 +0000
Message-ID: <255518.patch.d94dcd9be07b@nixpkgs.nixlore.dev>
In-Reply-To: <255518@nixpkgs.nixlore.dev>
References: <255518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255518/commits/d94dcd9be07b11987a49562a99c70cb117110664
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/mobile-config.nix         | 2 +-
 .../applications/networking/browsers/firefox/packages.nix | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/mobile-config.nix b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
index 6e43295697ea..1946c9a36982 100644
--- a/pkgs/applications/networking/browsers/firefox/mobile-config.nix
+++ b/pkgs/applications/networking/browsers/firefox/mobile-config.nix
@@ -5,7 +5,7 @@ let
     owner = "postmarketOS";
     repo = "mobile-config-firefox";
     rev = "ff2f07873f4ebc6e220da0e9b9f04c69f451edda";
-    sha256 = "sha256-8wRz8corz00+0qROMiOmZAddM4tjfmE91bx0+P8JNx4=";
+    hash = "sha256-8wRz8corz00+0qROMiOmZAddM4tjfmE91bx0+P8JNx4=";
   };
   userChrome = runCommand "userChrome.css" {} ''
     cat ${pkg}/src/userChrome/*.css > $out
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 2d05c4699348..4a230823a0b2 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -6,7 +6,7 @@
     version = "117.0.1";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "1583b0ad3b3b17c59bfbfb3e416074766327d0b926ef4f6c6b1e3b2d7cf6a18dec592b7d17fab9493ba1506f3540a02277096d28616dd29b6e7b9e93905f2071";
+      hash = "sha512-FYOwrTs7F8Wb+/s+QWB0dmMn0Lkm709sax47LXz2oY3sWSt9F/q5STuhUG81QKAidwltKGFt0ptue56TkF8gcQ==";
     };
 
     meta = {
@@ -34,7 +34,7 @@
     applicationName = "Mozilla Firefox Beta";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "17dc6dbfe1c3085a7c85d53d7980660471253e64d081a01e59d0273b75c4000476bad31fe155c976a18c561c09c21ae9a95775c81bb99c5a53bea89f79b07cfb";
+      hash = "sha512-F9xtv+HDCFp8hdU9eYBmBHElPmTQgaAeWdAnO3XEAAR2utMf4VXJdqGMVhwJwhrpqVd1yBu5nFpTvqifebB8+w==";
     };
 
     meta = {
@@ -63,7 +63,7 @@
     branding = "browser/branding/aurora";
     src = fetchurl {
       url = "mirror://mozilla/devedition/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "636df06a41bba9909c50a1c433a6d14d42573cfa8ba28e57b87ed709fb06d81c1fcf4a24a8e1c794b6b7eb894a72e188d5e91bb46ce589a3438c8b75acb6e812";
+      hash = "sha512-Y23wakG7qZCcUKHEM6bRTUJXPPqLoo5XuH7XCfsG2Bwfz0okqOHHlLa364lKcuGI1ekbtGzliaNDjIt1rLboEg==";
     };
 
     meta = {
@@ -94,7 +94,7 @@
     applicationName = "Mozilla Firefox ESR";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "5f9ff96996e3c482fa4d2e2861fdf14d2154bf0277d412bf9c9435204c7e2e2539ce7ef0891d8dafc74d5a12650a5ccd33d79547aa1bbb2c2a0972aaeb755edf";
+      hash = "sha512-X5/5aZbjxIL6TS4oYf3xTSFUvwJ31BK/nJQ1IEx+LiU5zn7wiR2Nr8dNWhJlClzNM9eVR6obuywqCXKq63Ve3w==";
     };
 
     meta = {
