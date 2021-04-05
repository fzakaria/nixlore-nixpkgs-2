From: "Gregory Schwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update pkgs/applications/science/biology/meme-suite/default.nix
Date: Mon, 05 Apr 2021 15:01:08 +0000
Message-ID: <118603.patch.1aaee5f62dbe@nixpkgs.nixlore.dev>
In-Reply-To: <118603@nixpkgs.nixlore.dev>
References: <118603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118603/commits/1aaee5f62dbebfdd39c09e29cbfc28f09287b5b3
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/biology/meme-suite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
index 954abcfa5956..722f40836678 100644
--- a/pkgs/applications/science/biology/meme-suite/default.nix
+++ b/pkgs/applications/science/biology/meme-suite/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "5.1.1";
 
   src = fetchurl {
-    url = "http://meme-suite.org/meme-software/5.1.1/meme-5.1.1.tar.gz";
+    url = "http://meme-suite.org/meme-software/${version}/meme-${version}.tar.gz";
     sha256 = "38d73d256d431ad4eb7da2c817ce56ff2b4e26c39387ff0d6ada088938b38eb5";
   };
 
