From: "Payas Relekar" <relekarpayas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv : 3.13.12-patch -> 3.15.9
Date: Fri, 09 Jul 2021 16:22:15 +0000
Message-ID: <129769.patch.4b0dcec686f5@nixpkgs.nixlore.dev>
In-Reply-To: <129769@nixpkgs.nixlore.dev>
References: <129769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129769/commits/4b0dcec686f5917036a33acd606188e043b2b303
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/unciv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
index 6d9deb022e7c..307138c03aaa 100644
--- a/pkgs/games/unciv/default.nix
+++ b/pkgs/games/unciv/default.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "unciv";
-  version = "3.13.12-patch1";
+  version = "3.15.9";
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    sha256 = "sha256-SgDfa3henwUb+oKybFJhvo1GkmC24wWz3U78etk+Dsk=";
+    sha256 = "sha256-ONp7M6nMlVjxNnsIveDpqV7/WahydphP16DFDrcjY4E=";
   };
 
   dontUnpack = true;
