From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/61] flashlight: set more cmake flags
Date: Mon, 30 Jan 2023 10:02:19 +0000
Message-ID: <213532.patch.d4efcc9f459a@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/d4efcc9f459a22f2c2e97ce0ead60634dbdf3ac5
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/0_3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
index 4e448425e257..b309aff789b0 100644
--- a/pkgs/development/libraries/science/math/flashlight/0_3.nix
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
     "-DFL_BUILD_PKG_SPEECH=ON"
     "-DFL_BUILD_PKG_RUNTIME=ON"
+    "-DFL_BUILD_LIB_COMMON=ON" # for FL_BUILD_PKG_RUNTIME
     #
   ];
 
