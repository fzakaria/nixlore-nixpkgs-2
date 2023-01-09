From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] Update pkgs/applications/video/glaxnimate/default.nix
Date: Mon, 09 Jan 2023 20:53:04 +0000
Message-ID: <209938.patch.c1e026bdc52e@nixpkgs.nixlore.dev>
In-Reply-To: <209938@nixpkgs.nixlore.dev>
References: <209938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209938/commits/c1e026bdc52eef14afc1f9a297ff9483978ad701
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Manuel Bärenz <programming@manuelbaerenz.de>
---
 pkgs/applications/video/glaxnimate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index 143c2cbec46e..7d42156b8977 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     zlib
     potrace
+    # Upstream asks for libav dependency, which is fulfilled by ffmpeg
     ffmpeg
-    # gst_all_1.gst-libav # Note that since gst-libav-1.6, libav is actually ffmpeg
     libarchive
     python3
     qtbase
