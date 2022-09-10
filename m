From: "Pauan" <pauanyu+github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: 3.2.0 -> 3.3.0
Date: Sat, 10 Sep 2022 23:57:16 +0000
Message-ID: <190732.patch.5a909994e42a@nixpkgs.nixlore.dev>
In-Reply-To: <190732@nixpkgs.nixlore.dev>
References: <190732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190732/commits/5a909994e42a6651228a29e9d9fc2a1d69c1a7e3
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index ea59e9bd108f..c6f16733cc21 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -28,11 +28,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "blender";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchurl {
     url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
-    hash = "sha256-k78LL1urcQWxnF1lSoSi3CH3Ylhzo2Bk2Yvq5zbTYEo=";
+    hash = "sha256-IsUaTmY4XLFIGKpNdtz3+m1uEDr7DTaRbhLqFZiNIfA=";
   };
 
   patches = lib.optional stdenv.isDarwin ./darwin.patch;
