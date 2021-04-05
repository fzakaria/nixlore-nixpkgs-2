From: "Gregory W. Schwartz" <gsch@pennmedicine.upenn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Moved zlib to buildInputs.
Date: Mon, 05 Apr 2021 15:01:09 +0000
Message-ID: <118603.patch.7fa1ffeb7c5d@nixpkgs.nixlore.dev>
In-Reply-To: <118603@nixpkgs.nixlore.dev>
References: <118603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118603/commits/7fa1ffeb7c5d428ba1a346b84c72e4f9c802cea5
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/meme-suite/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
index 722f40836678..a0216d786e17 100644
--- a/pkgs/applications/science/biology/meme-suite/default.nix
+++ b/pkgs/applications/science/biology/meme-suite/default.nix
@@ -9,7 +9,8 @@ stdenv.mkDerivation rec {
     sha256 = "38d73d256d431ad4eb7da2c817ce56ff2b4e26c39387ff0d6ada088938b38eb5";
   };
 
-  nativeBuildInputs = [ perl python3 zlib ];
+  buildInputs = [ zlib ];
+  nativeBuildInputs = [ perl python3 ];
 
   meta = with lib; {
     description = "Motif-based sequence analysis tools";
