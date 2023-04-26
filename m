From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar: 6.2.5 -> 6.2.11
Date: Wed, 26 Apr 2023 04:19:20 +0000
Message-ID: <228260.patch.cce979dd88fc@nixpkgs.nixlore.dev>
In-Reply-To: <228260@nixpkgs.nixlore.dev>
References: <228260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228260/commits/cce979dd88fc96724bb2cb0f7802be9eaba2ad49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unrar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/archivers/unrar/default.nix b/pkgs/tools/archivers/unrar/default.nix
index 74f1bcfe9b8b..48723e7bc135 100644
--- a/pkgs/tools/archivers/unrar/default.nix
+++ b/pkgs/tools/archivers/unrar/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "unrar";
-  version = "6.2.5";
+  version = "6.2.11";
 
   src = fetchurl {
     url = "https://www.rarlab.com/rar/unrarsrc-${version}.tar.gz";
-    hash = "sha256-mjl0QQ0dNA45mN0qb5j6776DjK1VYmbnFK37Doz5N3w=";
+    hash = "sha256-qAXhUNVkRXcPcahcP73Jq0sE++YbActXGC2G/j5+bOw=";
   };
 
   postPatch = ''
