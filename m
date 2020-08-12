From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] croc: enable checks
Date: Wed, 12 Aug 2020 11:57:52 +0000
Message-ID: <95251.patch.b98dd2390511@nixpkgs.nixlore.dev>
In-Reply-To: <95251@nixpkgs.nixlore.dev>
References: <95251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95251/commits/b98dd2390511ff9437e8bbd7c497606b33ff39d3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/croc/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
index 29bc6140b516..a4e791dbc54f 100644
--- a/pkgs/tools/networking/croc/default.nix
+++ b/pkgs/tools/networking/croc/default.nix
@@ -13,8 +13,6 @@ buildGoModule rec {
 
   vendorSha256 = "0qfrc3c4fsg3w2zcpdr93ilknxhshcysvin029va154sq3zmggbn";
 
-  doCheck = false;
-
   subPackages = [ "." ];
 
   meta = with stdenv.lib; {
