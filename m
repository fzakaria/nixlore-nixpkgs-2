From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] mftrace: remove obsolete texlive attributes
Date: Thu, 17 Aug 2023 19:55:19 +0000
Message-ID: <249803.patch.5b06dd0c100d@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/5b06dd0c100dadbce17d229388d574a2ff08fef4
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/mftrace/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
index 4b8a0350c8b1..61f7f8f5b8c1 100644
--- a/pkgs/tools/typesetting/tex/mftrace/default.nix
+++ b/pkgs/tools/typesetting/tex/mftrace/default.nix
@@ -44,9 +44,7 @@ stdenv.mkDerivation (finalAttrs: rec {
   # experimental texlive.combine support
   # (note that only the bin/ folder will be combined into texlive)
   passthru = {
-    tlType = "bin";
     tlDeps = with texlive; [ kpathsea t1utils metafont ];
-    pkgs = [ finalAttrs.finalPackage ];
   };
 
   meta = with lib; {
