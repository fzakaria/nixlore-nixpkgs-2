From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] waybar: remove deprecated -Dout meson option
Date: Tue, 17 Aug 2021 10:04:34 +0000
Message-ID: <134418.patch.358aafb69371@nixpkgs.nixlore.dev>
In-Reply-To: <134418@nixpkgs.nixlore.dev>
References: <134418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134418/commits/358aafb69371e6e6b8d603084aa71351052c9602
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 73321a514e63..59639c1613c0 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
       mpd = mpdSupport;
     }
   ) ++ [
-    "-Dout=${placeholder "out"}"
     "-Dsystemd=disabled"
   ];
 
