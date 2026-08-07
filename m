From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nightdiamond-cursors: fix version date
Date: Fri, 07 Aug 2026 01:27:17 +0000
Message-ID: <550063.patch.842b08e40f54@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/842b08e40f541c860f7e8752d0fef849079d4d1a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vimlinuz/NightDiamond-cursors/commit/49650765c3396ccee9ffb796608845d4660d5692 was made at 2026-04-28
---
 pkgs/by-name/ni/nightdiamond-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nightdiamond-cursors/package.nix b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
index 86b2d888498a..1ffdc6816e6c 100644
--- a/pkgs/by-name/ni/nightdiamond-cursors/package.nix
+++ b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nightdiamond-cursors";
-  version = "0-unstable-2026-05-11";
+  version = "0-unstable-2026-04-28";
 
   src = fetchFromGitHub {
     owner = "vimlinuz";
