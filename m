From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/logic/z3/default.nix
Date: Thu, 02 Jul 2020 21:11:20 +0000
Message-ID: <92096.patch.631254b54bce@nixpkgs.nixlore.dev>
In-Reply-To: <92096@nixpkgs.nixlore.dev>
References: <92096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92096/commits/631254b54bce68315b3d009fe5c4579be7eef936
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/applications/science/logic/z3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index ffa7e3106011..53dfb84760e8 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     mv $out/include $dev/include
   '' + optionalString pythonBindings ''
     mkdir -p $python/lib
-    mv $out/lib/python* $python/lib/
+    mv $lib/lib/python* $python/lib/
     ln -sf $lib/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} $python/${python.sitePackages}/z3/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
