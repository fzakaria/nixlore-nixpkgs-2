From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hare: unstable-2023-03-15 -> unstable-2023-04-23
Date: Wed, 24 May 2023 04:26:34 +0000
Message-ID: <233732.patch.cdea9097fd6a@nixpkgs.nixlore.dev>
In-Reply-To: <233732@nixpkgs.nixlore.dev>
References: <233732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233732/commits/cdea9097fd6afb43751e42f1cd1b50e2bffb4d58
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hare/hare/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/hare/hare/default.nix b/pkgs/development/compilers/hare/hare/default.nix
index 684baf629ef0..40f17993a0d6 100644
--- a/pkgs/development/compilers/hare/hare/default.nix
+++ b/pkgs/development/compilers/hare/hare/default.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare";
-  version = "unstable-2023-03-15";
+  version = "unstable-2023-04-23";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare";
-    rev = "488771bc8cef15557a44815eb6f7808df40a09f7";
-    hash = "sha256-1cSXWD8jpW1VJZDTDOkIabczqbaDCOWsyaUSGtsKsUM=";
+    rev = "464ec7a660b12ab1ef8e4dcc9d00604cec996c6e";
+    hash = "sha256-5/ObckDxosqUkFfDVhGA/0kwjFzDUxu420nkfa97vqM=";
   };
 
   nativeBuildInputs = [
@@ -94,6 +94,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.AndersonTorres ];
     inherit (harec.meta) platforms badPlatforms;
-    broken = stdenv.isAarch64; # still figuring how to set cross-compiling stuff
   };
 })
