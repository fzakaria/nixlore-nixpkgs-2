From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpvScripts.autoload: remove unused dependency on fetchurl
Date: Tue, 20 Apr 2021 18:25:46 +0000
Message-ID: <119968.patch.9485531db962@nixpkgs.nixlore.dev>
In-Reply-To: <119968@nixpkgs.nixlore.dev>
References: <119968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119968/commits/9485531db962409f5053cc53c8c6731f2dc0d93a
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/autoload.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/autoload.nix b/pkgs/applications/video/mpv/scripts/autoload.nix
index 1840040d8368..8f09070c5f4f 100644
--- a/pkgs/applications/video/mpv/scripts/autoload.nix
+++ b/pkgs/applications/video/mpv/scripts/autoload.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, fetchurl, mpv-unwrapped, lib }:
+{ stdenvNoCC, mpv-unwrapped, lib }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "mpv-autoload";
