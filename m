From: "rychale" <alexey.a.rychkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils 2.35.1 -> 2.36.1
Date: Wed, 03 Mar 2021 15:38:32 +0000
Message-ID: <114990.patch.51eb60457e49@nixpkgs.nixlore.dev>
In-Reply-To: <114990@nixpkgs.nixlore.dev>
References: <114990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114990/commits/51eb60457e49ceaf70ccef3a547a454be11c2975
X-GitHub-Login: rychale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 5022f8a7f8cc..dafec0ca5f78 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -19,7 +19,7 @@
 let
   reuseLibs = enableShared && withAllTargets;
 
-  version = "2.35.1";
+  version = "2.36.1";
   basename = "binutils";
   # The targetPrefix prepended to binary names to allow multiple binuntils on the
   # PATH to both be usable.
@@ -34,7 +34,7 @@ let
   # HACK to ensure that we preserve source from bootstrap binutils to not rebuild LLVM
   normal-src = stdenv.__bootPackages.binutils-unwrapped.src or (fetchurl {
     url = "mirror://gnu/binutils/${basename}-${version}.tar.bz2";
-    sha256 = "sha256-Mg56HQ9G/Nn0E/EEbiFsviO7K85t62xqYzBEJeSLGUI=";
+    sha256 = "sha256-W0vS554wzo2wq9dt0sLq4UqUziEs/FnTw30j4kvG16M=";
   });
 in
 
