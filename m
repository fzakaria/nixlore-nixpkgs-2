From: "Have a good time" <i@niconiconi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cataclysm-dda-git: fix trailing whitespace
Date: Thu, 18 Aug 2022 02:55:23 +0000
Message-ID: <187209.patch.800825d1f022@nixpkgs.nixlore.dev>
In-Reply-To: <187209@nixpkgs.nixlore.dev>
References: <187209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187209/commits/800825d1f0224df9cbeb8d0e71933026860fe98b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/git.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index dffe14ddb914..46ffb237e70b 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -26,7 +26,7 @@ let
       # Unconditionally look for translation files in $out/share/locale
       ./locale-path-git.patch
     ];
-    
+
     makeFlags = common.makeFlags ++ [
       "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
     ];
