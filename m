From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] synology-drive-client: fix editorconfig lint: rm whitespaces
Date: Fri, 05 Nov 2021 06:25:16 +0000
Message-ID: <144706.patch.f3e8eb217c4b@nixpkgs.nixlore.dev>
In-Reply-To: <144706@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706/commits/f3e8eb217c4b619f6d4cd4a85e84a406b3c8526e
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/synology-drive-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
index 7db15ba37b88..990e9691516d 100644
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -3,7 +3,7 @@ let
   pname = "synology-drive-client";
   buildNumber = "12682";
   version = "3.0.2";
-  baseUrl = "https://global.download.synology.com/download/Utility/SynologyDriveClient";    
+  baseUrl = "https://global.download.synology.com/download/Utility/SynologyDriveClient";
   meta = with lib; {
     description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server.";
     homepage = "https://www.synology.com/en-global/dsm/feature/drive";
@@ -44,7 +44,7 @@ let
 
   darwin = stdenv.mkDerivation {
     inherit pname version;
-    
+
     src = fetchurl {
       url = "${baseUrl}/${version}-${buildNumber}/Mac/Installer/synology-drive-client-${buildNumber}.dmg";
       sha256 = "1mlv8gxzivgxm59mw1pd63yq9d7as79ihm7166qyy0h0b0m04q2m";
