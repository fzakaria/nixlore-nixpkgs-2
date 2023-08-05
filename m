From: "chewblacka" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remnote 1.8.52 -> 1.12.3
Date: Sat, 05 Aug 2023 15:00:50 +0000
Message-ID: <247342.patch.9afc0692184a@nixpkgs.nixlore.dev>
In-Reply-To: <247342@nixpkgs.nixlore.dev>
References: <247342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247342/commits/9afc0692184ae595a29da35147e910bc4c05cc43
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated remnote from version 1.8.52 to 1.12.3
---
 pkgs/applications/misc/remnote/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index 9616790ba7cf..95e2be6f5461 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -2,11 +2,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "remnote";
-  version = "1.8.52";
+  version = "1.12.3";
 
   src = fetchurl {
-    url = "https://download.remnote.io/RemNote-${version}.AppImage";
-    sha256 = "sha256-0t4i/4dlZ1tv4kz8eD5cjIuhx0lT8dQbh+bpjqAfqTE=";
+    url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
+    sha256 = "sha256-qLEEIzTE5h9+9tWL0qSFCqN/MW124NtIacqiKnhlbp8=";
   };
 
   meta = with lib; {
