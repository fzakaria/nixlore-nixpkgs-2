From: =?utf-8?q?Moritz_B=C3=B6hme?= <42215704+MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] synology-drive: fixes formatting
Date: Sun, 17 Oct 2021 11:20:55 +0000
Message-ID: <141977.patch.8d60bd4027cb@nixpkgs.nixlore.dev>
In-Reply-To: <141977@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977/commits/8d60bd4027cb9d5edfd0d20a89281c45b268e9f7
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/synology-drive/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
index c77cb23d0c83..ef159133d1a9 100644
--- a/pkgs/applications/networking/synology-drive/default.nix
+++ b/pkgs/applications/networking/synology-drive/default.nix
@@ -6,8 +6,7 @@ qt5.mkDerivation rec {
   version = "3.0.1-${subVersion}";
 
   src = fetchurl {
-    url =
-      "https://global.download.synology.com/download/Utility/SynologyDriveClient/${version}/Ubuntu/Installer/x86_64/synology-drive-client-${subVersion}.x86_64.deb";
+    url = "https://global.download.synology.com/download/Utility/SynologyDriveClient/${version}/Ubuntu/Installer/x86_64/synology-drive-client-${subVersion}.x86_64.deb";
     sha256 = "1yyv6zgszsym22kf4jvlan7n9lw09fw24fyrh7c8pzbb2029gp8a";
   };
 
