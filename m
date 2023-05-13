From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plex-mpv-shim: add devusb to maintainers
Date: Sat, 13 May 2023 00:47:08 +0000
Message-ID: <231563.patch.c2adda6f9d69@nixpkgs.nixlore.dev>
In-Reply-To: <231563@nixpkgs.nixlore.dev>
References: <231563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231563/commits/c2adda6f9d6937683aa35a73137281a3180833cb
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/plex-mpv-shim/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
index 8a2094bbb553..3fb6c2486bf4 100644
--- a/pkgs/applications/video/plex-mpv-shim/default.nix
+++ b/pkgs/applications/video/plex-mpv-shim/default.nix
@@ -31,6 +31,7 @@ buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/iwalton3/plex-mpv-shim";
     description = "Allows casting of videos to MPV via the Plex mobile and web app";
+    maintainers = with maintainers; [ devusb ];
     license = licenses.mit;
   };
 }
