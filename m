From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Update pkgs/applications/science/biology/meme-suite/default.nix
Date: Mon, 05 Apr 2021 15:01:10 +0000
Message-ID: <118603.patch.a0a1381f4c1e@nixpkgs.nixlore.dev>
In-Reply-To: <118603@nixpkgs.nixlore.dev>
References: <118603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118603/commits/a0a1381f4c1e4361a188dd0138c793f2e48d306e
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/meme-suite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
index a0216d786e17..bfa561437e74 100644
--- a/pkgs/applications/science/biology/meme-suite/default.nix
+++ b/pkgs/applications/science/biology/meme-suite/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "5.1.1";
 
   src = fetchurl {
-    url = "http://meme-suite.org/meme-software/${version}/meme-${version}.tar.gz";
+    url = "https://meme-suite.org/meme-software/${version}/meme-${version}.tar.gz";
     sha256 = "38d73d256d431ad4eb7da2c817ce56ff2b4e26c39387ff0d6ada088938b38eb5";
   };
 
