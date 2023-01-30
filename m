From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/61] flashlight: add flac
Date: Mon, 30 Jan 2023 10:02:25 +0000
Message-ID: <213532.patch.faf9bdc54303@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/faf9bdc5430322254a091832294bda9e024b7aee
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 892c4c1e87df..ce0277eb9f89 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -52,6 +52,7 @@ CMakeLists.txt:      COMPONENT cereal
 , libsndfile
 , libogg
 , libvorbis
+, flac
 , kenlm
 , cudaSupport ? false # GPU backend
 , cudnnSupport ? false # GPU backend
@@ -131,6 +132,7 @@ stdenv.mkDerivation rec {
     libsndfile # for FL_BUILD_PKG_SPEECH
     libogg # for FL_BUILD_LIB_AUDIO
     libvorbis # for FL_BUILD_LIB_AUDIO
+    flac # for FL_BUILD_LIB_AUDIO
     kenlm # for what?
 
 /*
