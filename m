From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmstream: unstable-2022-02-21 -> unstable-2022-10-29
Date: Mon, 07 Nov 2022 04:48:30 +0000
Message-ID: <199969.patch.477be61b860c@nixpkgs.nixlore.dev>
In-Reply-To: <199969@nixpkgs.nixlore.dev>
References: <199969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199969/commits/477be61b860c7659131917d4d4950c4994e4741d
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vgmstream/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
index f696c5061864..d25d463a6fb4 100644
--- a/pkgs/applications/audio/vgmstream/default.nix
+++ b/pkgs/applications/audio/vgmstream/default.nix
@@ -2,17 +2,17 @@
 , mpg123, ffmpeg, libvorbis, libao, jansson, speex
 }:
 let
-  vgmstreamVersion = "r1702-5596-00bdb165b";
+  vgmstreamVersion = "r1800-5942-d0d2c1181";
 in
 stdenv.mkDerivation rec {
   pname = "vgmstream";
-  version = "unstable-2022-02-21";
+  version = "unstable-2022-10-29";
 
   src = fetchFromGitHub {
     owner = "vgmstream";
     repo = "vgmstream";
-    rev = "00bdb165ba6b55420bbd5b21f54c4f7a825d15a0";
-    sha256 = "18g1yqlnf48hi2xn2z2wajnjljpdbfdqmcmi7y8hi1r964ypmfcr";
+    rev = "d0d2c1181fb7f6bb8cd464ad46332939f466ed58";
+    sha256 = "006a9vjn014ypmzn2vb8di5jvsr16959zqz8x5wpzmsmq3iwnbn3";
   };
 
   passthru.updateScript = ./update.sh;
