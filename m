From: "be7a" <git@be7a.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mopidy-ytmusic: enable tests
Date: Tue, 18 Jan 2022 18:51:42 +0000
Message-ID: <155508.patch.5fd5a6cdcf71@nixpkgs.nixlore.dev>
In-Reply-To: <155508@nixpkgs.nixlore.dev>
References: <155508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155508/commits/5fd5a6cdcf716a29604589386feb93e8452962b9
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/ytmusic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/ytmusic.nix b/pkgs/applications/audio/mopidy/ytmusic.nix
index 41edec2135ba..ee9159adb355 100644
--- a/pkgs/applications/audio/mopidy/ytmusic.nix
+++ b/pkgs/applications/audio/mopidy/ytmusic.nix
@@ -20,8 +20,8 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace setup.py \
       --replace 'ytmusicapi>=0.19.1,<0.20.0' 'ytmusicapi>=0.19.1'
   '';
-  
-  doCheck = false;
+
+  doCheck = true;
 
   meta = with lib; {
     description = "Mopidy extension for playing music from YouTube Music";
