From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/64] treewide: fix misspellings of "reimplementation"
Date: Thu, 12 May 2022 06:18:02 +0000
Message-ID: <172663.patch.6cf027fc776f@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/6cf027fc776f320a5215ffe04aaaecd144f10926
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ponysay/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ponysay/default.nix b/pkgs/tools/misc/ponysay/default.nix
index 2fb48f05850e..6429be5d287d 100644
--- a/pkgs/tools/misc/ponysay/default.nix
+++ b/pkgs/tools/misc/ponysay/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Cowsay reimplemention for ponies";
+    description = "Cowsay reimplementation for ponies";
     homepage = "https://github.com/erkin/ponysay";
     license = licenses.gpl3;
     maintainers = with maintainers; [ bodil ];
