From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: remove setting of CMAKE_CXX_STANDARD flag
Date: Mon, 07 Jun 2021 17:51:38 +0000
Message-ID: <126105.patch.83cb2567eb4a@nixpkgs.nixlore.dev>
In-Reply-To: <126105@nixpkgs.nixlore.dev>
References: <126105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126105/commits/83cb2567eb4ae2b0838d6331ce31a2dfd6863fc1
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/abseil-cpp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
index a1610ce82624..93c69348aede 100644
--- a/pkgs/development/libraries/abseil-cpp/default.nix
+++ b/pkgs/development/libraries/abseil-cpp/default.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DCMAKE_CXX_STANDARD=17"
     "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
   ];
 
