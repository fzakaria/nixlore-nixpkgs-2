From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update default.nix
Date: Tue, 02 Nov 2021 16:04:01 +0000
Message-ID: <144257.patch.d74dff6db6e4@nixpkgs.nixlore.dev>
In-Reply-To: <144257@nixpkgs.nixlore.dev>
References: <144257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144257/commits/d74dff6db6e46bc407fb20ac450c6960c3a09cee
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/openshot-qt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
index daaebdfbfbab..b6e61a380757 100644
--- a/pkgs/applications/video/openshot-qt/default.nix
+++ b/pkgs/applications/video/openshot-qt/default.nix
@@ -7,7 +7,7 @@
 , gtk3
 , libopenshot
 , python3Packages
-, qtsvg 
+, qtsvg
 , wrapGAppsHook
 }:
 
@@ -22,16 +22,16 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     sha256 = "0pa8iwl217503bjlqg2zlrw5lxyq5hvxrf5apxrh3843hj1w1myv";
   };
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     doxygen
     wrapGAppsHook
   ];
 
-  buildInputs = [ 
+  buildInputs = [
     gtk3
   ];
 
-  propagatedBuildInputs = with python3Packages; [ 
+  propagatedBuildInputs = with python3Packages; [
     httplib2
     libopenshot
     pyqt5_with_qtwebkit
