From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 3.9.1 -> 3.9.3
Date: Mon, 09 Nov 2020 09:08:14 +0000
Message-ID: <103191.patch.3f677c5ddc86@nixpkgs.nixlore.dev>
In-Reply-To: <103191@nixpkgs.nixlore.dev>
References: <103191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103191/commits/3f677c5ddc86c7b34798be2f0e65678a00350c37
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 447a27ad0822..d1e7b4f29954 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchurl, writeText, plugins ? [ ] }:
 
 let
-  version = "3.9.1";
+  version = "3.9.3";
   stableVersion = builtins.substring 0 2 (builtins.replaceStrings ["."] [""] version);
 
 in stdenv.mkDerivation rec {
@@ -11,7 +11,7 @@ in stdenv.mkDerivation rec {
   src = fetchurl {
     url =
       "https://download.moodle.org/stable${stableVersion}/${pname}-${version}.tgz";
-    sha256 = "sha256-6QJDEInUQQSNj3kThQ65o2cT6JaRy0FrEKy+EcDMVvs=";
+    sha256 = "sha256-w3y2DVQWXFAsFF7Zx0Zij5piRj9BCwRk4ntPSMFJQp8=";
   };
 
   phpConfig = writeText "config.php" ''
