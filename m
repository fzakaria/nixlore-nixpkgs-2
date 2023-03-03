From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mpvScripts.blacklistExtensions: init at unstable-2022-10-02
Date: Fri, 03 Mar 2023 12:35:22 +0000
Message-ID: <219349.patch.a3266137669c@nixpkgs.nixlore.dev>
In-Reply-To: <219349@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349/commits/a3266137669cc737199fc2f03b26efc0b76f2e74
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/occivink.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
index 1cf541ebf5fd..fc37dd1fe1f2 100644
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ b/pkgs/applications/video/mpv/scripts/occivink.nix
@@ -37,4 +37,9 @@ in
   # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
   seekTo = script { name = "seek-to"; meta.description = "Mpv script for seeking to a specific position"; };
 
+  blacklistExtensions = script {
+    name = "blacklist-extensions";
+    meta.description = "Automatically remove playlist entries based on their extension.";
+  };
+
 }
