From: "Robert Sand" <robert@pepzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Change homepage URL to string
Date: Wed, 19 Apr 2023 23:02:14 +0000
Message-ID: <227157.patch.93c5c1207b35@nixpkgs.nixlore.dev>
In-Reply-To: <227157@nixpkgs.nixlore.dev>
References: <227157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227157/commits/93c5c1207b352a9a7974effd4092cddb4d23a801
X-GitHub-Login: pepzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/remote-utilities-viewer/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
index 0f5e39dba5c7..d720bbbe187c 100644
--- a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
+++ b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with lib; {
-    homepage = https://www.remoteutilities.com/download/linux.php;
+    homepage = "https://www.remoteutilities.com/download/linux.php";
     description = "Remote Utilities Viewer for Linux";
     license = licenses.unfree;
     platforms = platforms.linux;
