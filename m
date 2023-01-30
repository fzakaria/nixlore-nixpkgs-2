From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/61] flashlight: add libogg
Date: Mon, 30 Jan 2023 10:02:23 +0000
Message-ID: <213532.patch.fadeb4025c07@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/fadeb4025c07947c9e9d9744f28506eddea348c1
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 096ff4613e91..226e10b2ef9e 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -50,6 +50,7 @@ CMakeLists.txt:      COMPONENT cereal
 , bzip2
 , zlib
 , libsndfile
+, libogg
 , kenlm
 , cudaSupport ? false # GPU backend
 , cudnnSupport ? false # GPU backend
@@ -127,6 +128,7 @@ stdenv.mkDerivation rec {
     bzip2 # for FL_BUILD_LIB_TEXT
     zlib # for FL_BUILD_LIB_TEXT
     libsndfile # for FL_BUILD_PKG_SPEECH
+    libogg # for FL_BUILD_LIB_AUDIO
     kenlm # for what?
 
 /*
