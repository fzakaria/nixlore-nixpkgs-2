From: "legendofmiracles" <30902201+legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpvScripts.sponsorblock: fix blatant ignorance of CONTRIBUTING.md
Date: Tue, 11 Jan 2022 14:04:40 +0000
Message-ID: <154563.patch.54f8775d64d6@nixpkgs.nixlore.dev>
In-Reply-To: <154563@nixpkgs.nixlore.dev>
References: <154563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154563/commits/54f8775d64d6bcd3080b7c334a843a640a0dfe3e
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/sponsorblock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
index 5d33bfd92a48..79f026103f6f 100644
--- a/pkgs/applications/video/mpv/scripts/sponsorblock.nix
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation {
   passthru.scriptName = "sponsorblock.lua";
 
   meta = with lib; {
-    description = "mpv script to skip sponsored segments of YouTube videos";
+    description = "Script for mpv to skip sponsored segments of YouTube videos";
     homepage = "https://github.com/po5/mpv_sponsorblock";
     license = licenses.gpl3;
     platforms = platforms.all;
