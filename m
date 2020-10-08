From: "CreativeCactus" <CreativeCactus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix/ Whitespace
Date: Thu, 08 Oct 2020 08:54:28 +0000
Message-ID: <100019.patch.ce7a53349e1a@nixpkgs.nixlore.dev>
In-Reply-To: <100019@nixpkgs.nixlore.dev>
References: <100019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100019/commits/ce7a53349e1aad549e76ce3a35f42251c7f48398
X-GitHub-Login: CreativeCactus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index a2300d413389..b82e17b5a3ef 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -13,7 +13,7 @@ in stdenv.mkDerivation {
   };
 
   dontBuild = true;
- 
+
   installPhase = ''
     mkdir -p $out/bin ;
     chmod +x nb ;
