From: "Martin Puppe" <dev@mpuppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dehydrated: apply nixpkgs-fmt
Date: Sun, 05 Mar 2023 14:54:24 +0000
Message-ID: <219694.patch.833bd514a247@nixpkgs.nixlore.dev>
In-Reply-To: <219694@nixpkgs.nixlore.dev>
References: <219694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219694/commits/833bd514a247269d9e4896edc43b3e14f50105b0
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/dehydrated/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
index e53141be7014..5ecb40f3c395 100644
--- a/pkgs/tools/admin/dehydrated/default.nix
+++ b/pkgs/tools/admin/dehydrated/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -a dehydrated $out/bin
     wrapProgram "$out/bin/dehydrated" --prefix PATH : "${lib.makeBinPath [ openssl coreutils gnused gnugrep diffutils curl gawk ]}"
-    '';
+  '';
 
   meta = with lib; {
     inherit (src.meta) homepage;
