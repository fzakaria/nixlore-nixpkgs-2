From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/61] flashlight: fix libsndfile
Date: Mon, 30 Jan 2023 10:02:22 +0000
Message-ID: <213532.patch.0fe77d2d34f4@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/0fe77d2d34f432a9a28acf0bebce51b58f7594a0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 6cce1cb9cdae..096ff4613e91 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -49,7 +49,7 @@ CMakeLists.txt:      COMPONENT cereal
 , lzma
 , bzip2
 , zlib
-, sndfile
+, libsndfile
 , kenlm
 , cudaSupport ? false # GPU backend
 , cudnnSupport ? false # GPU backend
@@ -126,7 +126,7 @@ stdenv.mkDerivation rec {
     lzma # for FL_BUILD_LIB_TEXT
     bzip2 # for FL_BUILD_LIB_TEXT
     zlib # for FL_BUILD_LIB_TEXT
-    sndfile # for FL_BUILD_PKG_SPEECH
+    libsndfile # for FL_BUILD_PKG_SPEECH
     kenlm # for what?
 
 /*
