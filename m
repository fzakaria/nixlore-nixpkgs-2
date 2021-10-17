From: =?utf-8?q?Moritz_B=C3=B6hme?= <42215704+MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] synology-drive: changes longDiscription
Date: Sun, 17 Oct 2021 11:20:54 +0000
Message-ID: <141977.patch.cd5eb8ff8cec@nixpkgs.nixlore.dev>
In-Reply-To: <141977@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977/commits/cd5eb8ff8cec7168d0614f53a1a844dfcd8f5418
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/synology-drive/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
index da01212ffdb1..c77cb23d0c83 100644
--- a/pkgs/applications/networking/synology-drive/default.nix
+++ b/pkgs/applications/networking/synology-drive/default.nix
@@ -35,8 +35,10 @@ qt5.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.synology.com/";
     description = "Synchronize files between client and Synology NAS.";
-    longDescription =
-      "Drive for PC, the desktop utility of the DSM add-on package, Drive, allows you to sync and share files owned by you or shared by others between a centralized Synology NAS and multiple client computers.";
+    longDescription = ''
+      Drive for PC, the desktop utility of the DSM add-on package.
+      Drive, allows you to sync and share files owned by you or shared by others between a centralized Synology NAS and multiple client computers.
+    '';
     license = licenses.unfree;
     maintainers = with maintainers; [ MoritzBoehme ];
     platforms = [ "x86_64-linux" ];
