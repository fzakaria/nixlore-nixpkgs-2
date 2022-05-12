From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix patch url/hash
Date: Thu, 12 May 2022 19:10:20 +0000
Message-ID: <172741.patch.b9d66d358e88@nixpkgs.nixlore.dev>
In-Reply-To: <172741@nixpkgs.nixlore.dev>
References: <172741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172741/commits/b9d66d358e880788c98cf4cc3061835bab5af341
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Will Cohen <willcohen@users.noreply.github.com>
---
 pkgs/development/compilers/emscripten/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 1a72da2c499e..47464e52ddbd 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -40,8 +40,9 @@ stdenv.mkDerivation rec {
       resourceDir = "${llvmEnv}/lib/clang/${llvmPackages.release_version}/";
     })
     (fetchpatch {
-      url = "https://github.com/emscripten-core/emscripten/pull/16986.patch";
-      sha256 = "0wbnvdy6gyizmrvqwbdz9k2cs9cmni49iqn1hggsfcnkwn2qlddp";
+      # https://github.com/emscripten-core/emscripten/pull/16986
+      url = "https://github.com/emscripten-core/emscripten/commit/d5ef6937fe395488e23a82c1e582a7ea5c2dab83.patch";
+      sha256 = "sha256-YX5DG8i5x6S7XnU58etEapDd+o5SuzbFIGv8v/9+T3E=";
     })
   ];
 
