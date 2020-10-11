From: "Karol Chmist" <info+github@chmist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devilutionx 1.1.0-nixpkg-static-sdl2
Date: Sun, 11 Oct 2020 13:31:37 +0000
Message-ID: <100238.patch.a1c127649cfa@nixpkgs.nixlore.dev>
In-Reply-To: <100238@nixpkgs.nixlore.dev>
References: <100238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100238/commits/a1c127649cfad68fa096a20076d529352a934ed2
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/devilutionx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index 69d7e3ca6662..db8bc451ea63 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, cmake, SDL2, SDL2_mixer, SDL2_ttf, libsodium, pkg-config }:
 stdenv.mkDerivation rec {
-  version = "1.0.1";
+  version = "1.1.0-nixpkg-static-sdl2";
   pname = "devilutionx";
 
   src = fetchFromGitHub {
-    owner = "diasurgical";
+    owner = "karolchmist";
     repo = "devilutionX";
     rev = version;
-    sha256 = "1jvjlch9ql5s5jx9g5y5pkc2xn62199qylsmzpqzx1jc3k2vmw5i";
+    sha256 = "11brk4b34q8083qqczbrcj6yglnwzar040b2di9g5d34lc075vb5";
   };
 
   NIX_CFLAGS_COMPILE = [
