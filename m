From: "M. Ian Graham" <games@miangraham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: remove miangraham from maintainers
Date: Tue, 25 Jul 2023 11:48:11 +0000
Message-ID: <245369.patch.a5ecbb101f30@nixpkgs.nixlore.dev>
In-Reply-To: <245369@nixpkgs.nixlore.dev>
References: <245369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245369/commits/a5ecbb101f302d5999add2f21f3c5453ef282a05
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 2ac85084b413..286fc8fcc952 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation rec {
       video content, efficiently
     '';
     homepage = "https://obsproject.com";
-    maintainers = with maintainers; [ jb55 MP2E V miangraham ];
+    maintainers = with maintainers; [ jb55 MP2E V ];
     license = licenses.gpl2Plus;
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
     mainProgram = "obs";
