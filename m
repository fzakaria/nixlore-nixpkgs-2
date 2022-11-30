From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Correctly install libjsonnet
Date: Wed, 30 Nov 2022 13:14:47 +0000
Message-ID: <203745.patch.ab5da2f5e61f@nixpkgs.nixlore.dev>
In-Reply-To: <203745@nixpkgs.nixlore.dev>
References: <203745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203745/commits/ab5da2f5e61fb57dab252c50373d7c642a264aeb
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jsonnet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
index 20bde279be48..acfdac8bf248 100644
--- a/pkgs/development/compilers/jsonnet/default.nix
+++ b/pkgs/development/compilers/jsonnet/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin $out/lib $out/include $out/share/doc/jsonnet
     cp jsonnet $out/bin/
     cp jsonnetfmt $out/bin/
-    cp libjsonnet*.so $out/lib/
+    cp libjsonnet*.so* $out/lib/
     cp -a include/*.h $out/include/
     cp -r ./html $out/share/doc/jsonnet
   '';
