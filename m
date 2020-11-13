From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musescore: minor style fix
Date: Fri, 13 Nov 2020 01:03:52 +0000
Message-ID: <103651.patch.9362cdb9a0f4@nixpkgs.nixlore.dev>
In-Reply-To: <103651@nixpkgs.nixlore.dev>
References: <103651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103651/commits/9362cdb9a0f419bb5e8dc630fb651e8274298769
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/darwin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
index 4be489eabc4e..4a2ae29f36ad 100644
--- a/pkgs/applications/audio/musescore/darwin.nix
+++ b/pkgs/applications/audio/musescore/darwin.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = concatStringsSep "." versionComponents;
 
   # The disk image contains the .app and a symlink to /Applications.
-  sourceRoot="${appName}.app";
+  sourceRoot = "${appName}.app";
 
   src = fetchurl {
     url =  "ftp://ftp.osuosl.org/pub/musescore/releases/MuseScore-${concatStringsSep "." (take 3 versionComponents)}/MuseScore-${version}.dmg";
