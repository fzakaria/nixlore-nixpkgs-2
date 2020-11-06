From: "Andrew Fontaine" <andrew@afontaine.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plexamp: 3.2.0 -> 3.3.1
Date: Fri, 06 Nov 2020 00:06:35 +0000
Message-ID: <102972.patch.3a4ace61f8a4@nixpkgs.nixlore.dev>
In-Reply-To: <102972@nixpkgs.nixlore.dev>
References: <102972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102972/commits/3a4ace61f8a4842485b245f3b641d8cbdf2857c7
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://forums.plex.tv/t/plexamp-release-notes/221280/20
---
 pkgs/applications/audio/plexamp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
index 277382452313..2c33584e3621 100644
--- a/pkgs/applications/audio/plexamp/default.nix
+++ b/pkgs/applications/audio/plexamp/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "plexamp";
-  version = "3.2.0";
+  version = "3.3.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://plexamp.plex.tv/plexamp.plex.tv/desktop/Plexamp-${version}.AppImage";
-    sha256 = "R1BhobnwoU7oJ7bNes8kH2neXqHlMPbRCNjcHyzUPqo=";
     name="${pname}-${version}.AppImage";
+    sha256 = "6/asP8VR+rJ52lKKds46gSw1or9suUEmyR75pjdWHIQ=";
   };
 
   appimageContents = appimageTools.extractType2 {
