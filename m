From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/games/runescape-launcher/default.nix
Date: Thu, 23 Sep 2021 16:38:46 +0000
Message-ID: <139193.patch.e2ff807c6079@nixpkgs.nixlore.dev>
In-Reply-To: <139193@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193/commits/e2ff807c607901ec05b3cdcebde72907baeefe6a
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runescape-launcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
index 3a0a0718cf1a..8b678d792fcb 100644
--- a/pkgs/games/runescape-launcher/default.nix
+++ b/pkgs/games/runescape-launcher/default.nix
@@ -7,8 +7,8 @@
 let
 
   runescape = stdenv.mkDerivation rec {
-    version = "2.2.9";
     pname = "runescape-launcher";
+    version = "2.2.9";
 
     src = fetchurl {
       url = "https://content.runescape.com/downloads/ubuntu/pool/non-free/r/${pname}/${pname}_${version}_amd64.deb";
