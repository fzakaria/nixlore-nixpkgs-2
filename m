From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/networking/dhcpcd/default.nix
Date: Thu, 01 Apr 2021 17:05:08 +0000
Message-ID: <118264.patch.9ee1a537f04d@nixpkgs.nixlore.dev>
In-Reply-To: <118264@nixpkgs.nixlore.dev>
References: <118264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118264/commits/9ee1a537f04dba5c362bef1ae06dad814546586d
X-GitHub-Login: dshkyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dhcpcd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
index ae3ec911c3f3..55a5bff4ec9e 100644
--- a/pkgs/tools/networking/dhcpcd/default.nix
+++ b/pkgs/tools/networking/dhcpcd/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchpatch {
       url = "https://roy.marples.name/git/dhcpcd/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070";
-      sha256 = "0kzpwjh2gzvl5lvlnw6lis610p67nassk3apns68ga2pyxlky8qb";
+      sha256 = "sha256-h1gg1QDi0pL0Qj+ld8Rb2trbsFmBI3XPxfX+/T5d0nA=";
     })
   ];
 
