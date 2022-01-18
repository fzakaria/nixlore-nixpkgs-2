From: "be7a" <bela.stoyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mopidy-ytmusic: remove explicit doCheck
Date: Tue, 18 Jan 2022 18:51:45 +0000
Message-ID: <155508.patch.834dc9b8067d@nixpkgs.nixlore.dev>
In-Reply-To: <155508@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508/commits/834dc9b8067dd27d943e512599d7feb7253f1fc6
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/ytmusic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index 4ee5515bb0e7..da5cbb3e4928 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -21,8 +21,6 @@ python3Packages.buildPythonApplication rec {
       --replace 'ytmusicapi>=0.20.0,<0.21.0' 'ytmusicapi>=0.20.0'
   '';
 
-  doCheck = true;
-
   meta = with lib; {
     description = "Mopidy extension for playing music from YouTube Music";
     homepage = "https://github.com/OzymandiasTheGreat/mopidy-ytmusic";
