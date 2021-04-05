From: "Gregory Schwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/applications/science/biology/meme-suite/default.nix
Date: Mon, 05 Apr 2021 15:01:06 +0000
Message-ID: <118603.patch.c8239ccb3588@nixpkgs.nixlore.dev>
In-Reply-To: <118603@nixpkgs.nixlore.dev>
References: <118603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118603/commits/c8239ccb358806e8ecbb1c055c469259b36787d6
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/biology/meme-suite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
index 201e2efa5b8a..6122d7f6bb05 100644
--- a/pkgs/applications/science/biology/meme-suite/default.nix
+++ b/pkgs/applications/science/biology/meme-suite/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ perl python3 zlib ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Motif-based sequence analysis tools";
     license = licenses.unfree;
     maintainers = with maintainers; [ gschwartz ];
