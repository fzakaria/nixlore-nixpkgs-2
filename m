From: "Dmytro Shkyra" <dmytro.shkyra@ukr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix: Cannot download dhcpch patch
Date: Thu, 01 Apr 2021 17:05:07 +0000
Message-ID: <118264.patch.7e920cf7c66e@nixpkgs.nixlore.dev>
In-Reply-To: <118264@nixpkgs.nixlore.dev>
References: <118264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118264/commits/7e920cf7c66eb76da7df4362d1c22fb7a46d83d0
X-GitHub-Login: dshkyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update a link to dhcpch patch.

Fixes #118253.
---
 pkgs/tools/networking/dhcpcd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
index 5bc56b9e03e4..ae3ec911c3f3 100644
--- a/pkgs/tools/networking/dhcpcd/default.nix
+++ b/pkgs/tools/networking/dhcpcd/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (fetchpatch {
-      url = "https://roy.marples.name/cgit/dhcpcd.git/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070";
+      url = "https://roy.marples.name/git/dhcpcd/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070";
       sha256 = "0kzpwjh2gzvl5lvlnw6lis610p67nassk3apns68ga2pyxlky8qb";
     })
   ];
