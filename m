From: "IvarWithoutBones" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagelol: 0.2 -> unstable-2021-03-27
Date: Sun, 20 Jun 2021 22:01:10 +0000
Message-ID: <127603.patch.0980037db767@nixpkgs.nixlore.dev>
In-Reply-To: <127603@nixpkgs.nixlore.dev>
References: <127603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127603/commits/0980037db76783c6f45a41d7d4b40136e57a64e6
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/imagelol/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/compression/imagelol/default.nix b/pkgs/tools/compression/imagelol/default.nix
index d54d2da2f90e..23afa223db50 100644
--- a/pkgs/tools/compression/imagelol/default.nix
+++ b/pkgs/tools/compression/imagelol/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "imagelol";
-  version = "0.2";
+  version = "unstable-2021-03-27";
 
   src = fetchFromGitHub {
     owner = "MCRedstoner2004";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "0978zdrfj41jsqm78afyyd1l64iki9nwjvhd8ynii1b553nn4dmd";
+    rev = "9be8791554d5090e1eb36af8ecb34fb711480ef1";
+    sha256 = "0843aqx42rsh99m23qjp8lwavydh49d113ih1x3b6yy22ax9asnx";
     fetchSubmodules = true;
   };
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp ./ImageLOL $out/bin
+    cp ./imagelol $out/bin
   '';
 
   meta = with lib; {
