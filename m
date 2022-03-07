From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] glob minor version
Date: Mon, 07 Mar 2022 23:04:26 +0000
Message-ID: <163217.patch.488bf75ca51c@nixpkgs.nixlore.dev>
In-Reply-To: <163217@nixpkgs.nixlore.dev>
References: <163217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163217/commits/488bf75ca51c24a9549a57b1b9614803fe71ad56
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/tools/compression/bzip2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
index 5338719b97a3..eaf2c4af37a8 100644
--- a/pkgs/tools/compression/bzip2/default.nix
+++ b/pkgs/tools/compression/bzip2/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   postInstall = ''
-    ln -s libbz2.so.1.0.6 $out/lib/libbz2.so.1.0
+    ln -s libbz2.so.1.0.* $out/lib/libbz2.so.1.0
   '';
 
   meta = with lib; {
