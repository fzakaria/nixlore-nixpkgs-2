From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/61] flashlight: remove postPatch
Date: Mon, 30 Jan 2023 10:01:50 +0000
Message-ID: <213532.patch.12759804773a@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/12759804773a64962a83d8dd1609796e10fc23d5
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/flashlight/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index e4bffcb2a6eb..0c0deada1cad 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -21,10 +21,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8=";
   };
 
-  postPatch = ''
-    cp ${./flashlight_fl_tensor_backend_jit_CMakeLists.txt} flashlight/fl/tensor/backend/jit/CMakeLists.txt
-  '';
-
   nativeBuildInputs = [
     cmake
   ];
