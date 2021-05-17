From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] liblibphone: use ffmpeg instead of ffmpeg_3
Date: Mon, 17 May 2021 13:11:36 +0000
Message-ID: <123366.patch.305bad4fcf35@nixpkgs.nixlore.dev>
In-Reply-To: <123366@nixpkgs.nixlore.dev>
References: <123366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123366/commits/305bad4fcf35785e0bd00a7f121b912ffdb67a29
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liblinphone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/liblinphone/default.nix b/pkgs/development/libraries/liblinphone/default.nix
index 3ef64823a024..e1c5e3f892b0 100644
--- a/pkgs/development/libraries/liblinphone/default.nix
+++ b/pkgs/development/libraries/liblinphone/default.nix
@@ -10,7 +10,7 @@
 , cyrus_sasl
 , doxygen
 , fetchFromGitLab
-, ffmpeg_3
+, ffmpeg
 , gdk-pixbuf
 , glib
 , graphviz
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     bzrtp
     cairo
     cyrus_sasl
-    ffmpeg_3
+    ffmpeg
     gdk-pixbuf
     glib
     gtk2
