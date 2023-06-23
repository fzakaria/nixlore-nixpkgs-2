From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/games/fallout2-ce/default.nix
Date: Fri, 23 Jun 2023 19:56:47 +0000
Message-ID: <239451.patch.d8953ade314c@nixpkgs.nixlore.dev>
In-Reply-To: <239451@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451/commits/d8953ade314c8c8e7104a16997623d56f98b895c
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/fallout2-ce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
index 5fe35727354c..72da803e641f 100644
--- a/pkgs/games/fallout2-ce/default.nix
+++ b/pkgs/games/fallout2-ce/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ SDL2 zlib ];
   hardeningDisable = [ "format" ];
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RelWithDebInfo" ];
+  cmakeBuildType = "RelWithDebInfo";
 
   postPatch = ''
     substituteInPlace third_party/fpattern/CMakeLists.txt --replace "FetchContent_Populate" "#FetchContent_Populate"
