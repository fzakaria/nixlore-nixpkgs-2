From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: Corrected git commit hash to be the tagged version, not the old tagged version
Date: Wed, 07 Jul 2021 16:09:18 +0000
Message-ID: <129555.patch.17d2bc7eeb46@nixpkgs.nixlore.dev>
In-Reply-To: <129555@nixpkgs.nixlore.dev>
References: <129555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129555/commits/17d2bc7eeb4640a9fc75607111d2688f677bf248
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/katago/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index 2457cd1cf961..fb08ef44710e 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -34,7 +34,7 @@ let
 in env.mkDerivation rec {
   pname = "katago";
   version = "1.9.1";
-  githash = "b846bddd88fbc5353e4a93fa514f6cbf45358362";
+  githash = "c3220a5a404af835792c476f3f24904e4b799444";
 
   src = fetchFromGitHub {
     owner = "lightvector";
