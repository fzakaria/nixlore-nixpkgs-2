From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/61] flashlight: add libvorbis
Date: Mon, 30 Jan 2023 10:02:24 +0000
Message-ID: <213532.patch.0e982ba01d76@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/0e982ba01d7600d00a4d04d8c94b7207fd1b8a6f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 226e10b2ef9e..892c4c1e87df 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -51,6 +51,7 @@ CMakeLists.txt:      COMPONENT cereal
 , zlib
 , libsndfile
 , libogg
+, libvorbis
 , kenlm
 , cudaSupport ? false # GPU backend
 , cudnnSupport ? false # GPU backend
@@ -129,6 +130,7 @@ stdenv.mkDerivation rec {
     zlib # for FL_BUILD_LIB_TEXT
     libsndfile # for FL_BUILD_PKG_SPEECH
     libogg # for FL_BUILD_LIB_AUDIO
+    libvorbis # for FL_BUILD_LIB_AUDIO
     kenlm # for what?
 
 /*
