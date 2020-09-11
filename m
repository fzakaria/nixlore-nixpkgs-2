From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fontmatrix: fix license information
Date: Fri, 11 Sep 2020 20:21:29 +0000
Message-ID: <97800.patch.c3677e5f642b@nixpkgs.nixlore.dev>
In-Reply-To: <97800@nixpkgs.nixlore.dev>
References: <97800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97800/commits/c3677e5f642bf1e59eab708d5b088faecb36f7b5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: symphorien <symphorien@users.noreply.github.com>
---
 pkgs/applications/graphics/fontmatrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/fontmatrix/default.nix b/pkgs/applications/graphics/fontmatrix/default.nix
index eaf8201ae019..3c67b11844d0 100644
--- a/pkgs/applications/graphics/fontmatrix/default.nix
+++ b/pkgs/applications/graphics/fontmatrix/default.nix
@@ -26,7 +26,7 @@ mkDerivation rec {
   meta = with lib; {
     description = "Fontmatrix is a free/libre font explorer for Linux, Windows and Mac";
     homepage = "https://github.com/fontmatrix/fontmatrix";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
 }
