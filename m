From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] bladebit: fix description
Date: Sat, 02 Sep 2023 09:26:08 +0000
Message-ID: <252913.patch.2de90cd98e34@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913/commits/2de90cd98e34f4272442bf9467449dcfc64daac7
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/bladebit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/bladebit/default.nix b/pkgs/applications/blockchains/bladebit/default.nix
index fa7b62c5bb88a..ed781e252aa52 100644
--- a/pkgs/applications/blockchains/bladebit/default.nix
+++ b/pkgs/applications/blockchains/bladebit/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/Chia-Network/bladebit";
-    description = "BladeBit - Fast Chia (XCH) k32-only Plotter";
+    description = "Fast Chia (XCH) k32-only Plotter";
     license = with licenses; [ asl20 ];
     maintainers = teams.chia.members;
     platforms = platforms.linux;
