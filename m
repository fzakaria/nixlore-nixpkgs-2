From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.mkXfceDerivation: fix homepage
Date: Sun, 13 Jun 2021 21:02:40 +0000
Message-ID: <126787.patch.a00e7fb0d197@nixpkgs.nixlore.dev>
In-Reply-To: <126787@nixpkgs.nixlore.dev>
References: <126787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126787/commits/a00e7fb0d197588370fd1df856718695f2314e35
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/about` now redirects to a sign in page, so link to the repo's root instead.
---
 pkgs/desktops/xfce/mkXfceDerivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/mkXfceDerivation.nix b/pkgs/desktops/xfce/mkXfceDerivation.nix
index a9f30ebfab55..7858450b0816 100644
--- a/pkgs/desktops/xfce/mkXfceDerivation.nix
+++ b/pkgs/desktops/xfce/mkXfceDerivation.nix
@@ -47,7 +47,7 @@ let
     };
 
     meta = with lib; {
-      homepage = "https://gitlab.xfce.org/${category}/${pname}/about";
+      homepage = "https://gitlab.xfce.org/${category}/${pname}";
       license = licenses.gpl2Plus; # some libraries are under LGPLv2+
       platforms = platforms.linux;
     };
