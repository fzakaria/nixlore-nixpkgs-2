From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emscripten: 3.1.39 -> 3.1.40
Date: Wed, 31 May 2023 15:06:49 +0000
Message-ID: <235216.patch.2f6dde3a98d1@nixpkgs.nixlore.dev>
In-Reply-To: <235216@nixpkgs.nixlore.dev>
References: <235216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235216/commits/2f6dde3a98d1c5341a76b253fc27bedf2d401de5
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 37a78442dda5..9cf1a9117db8 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "emscripten";
-  version = "3.1.39";
+  version = "3.1.40";
 
   llvmEnv = symlinkJoin {
     name = "emscripten-llvm-${version}";
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "emscripten-core";
     repo = "emscripten";
-    sha256 = "sha256-bC4mw2nHOM2pcVdsa3PyUAKghwpYTlWOw/sCPCrFpZ4=";
+    sha256 = "sha256-C6IvMKa9Iyr5bi0kO1PM2BarEp3BcjKR6OjyGwfOdyA=";
     rev = version;
     fetchSubmodules = true; # needed for test suite
   };
