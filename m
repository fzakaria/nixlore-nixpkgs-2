From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: 0.3.61 -> 0.3.62
Date: Mon, 12 Dec 2022 20:58:41 +0000
Message-ID: <205836.patch.2b4768634c21@nixpkgs.nixlore.dev>
In-Reply-To: <205836@nixpkgs.nixlore.dev>
References: <205836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205836/commits/2b4768634c2164988091a95043392c01f82f5106
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/0095-spa-data-dir.patch | 5 +++--
 pkgs/development/libraries/pipewire/default.nix             | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/0095-spa-data-dir.patch b/pkgs/development/libraries/pipewire/0095-spa-data-dir.patch
index d8241a809f65..449dae14ed45 100644
--- a/pkgs/development/libraries/pipewire/0095-spa-data-dir.patch
+++ b/pkgs/development/libraries/pipewire/0095-spa-data-dir.patch
@@ -1,8 +1,8 @@
 diff --git a/meson.build b/meson.build
-index 56599ebd1..3bed2d3e3 100644
+index ea7a5e667..f1ed96e0d 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -54,7 +54,7 @@ else
+@@ -55,7 +55,7 @@ else
  endif
  
  spa_plugindir = pipewire_libdir / spa_name
@@ -10,3 +10,4 @@ index 56599ebd1..3bed2d3e3 100644
 +spa_datadir = pipewire_libdir / spa_name
  
  alsadatadir = pipewire_datadir / 'alsa-card-profile' / 'mixer'
+ 
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 5b6573cb4313..2c4ba3bcce76 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -68,7 +68,7 @@ let
 
   self = stdenv.mkDerivation rec {
     pname = "pipewire";
-    version = "0.3.61";
+    version = "0.3.62";
 
     outputs = [
       "out"
@@ -86,7 +86,7 @@ let
       owner = "pipewire";
       repo = "pipewire";
       rev = version;
-      sha256 = "H1212aCsMENSmxhJiKF/RnpWK1bEz4HX2a1PJW6CC2U=";
+      sha256 = "sha256-LrDhcLWm+2hsZt69kyuKOP7Jy3xH2I0MR/5gzOE8sSI=";
     };
 
     patches = [
