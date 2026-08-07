From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] mplus-outline-fonts.githubRelease: fix version date
Date: Fri, 07 Aug 2026 01:26:38 +0000
Message-ID: <550063.patch.037cbfeb02ee@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/037cbfeb02eef0a62bc501c7740c3241dba2d78a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/coz-m/MPLUS_FONTS/commit/336fec4e9e7c1e61bd22b82e6364686121cf3932 was made at 2022-03-19
---
 pkgs/data/fonts/mplus-outline-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index bf56b2bdf339..f110062d40ea 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -32,7 +32,7 @@ in
 
   githubRelease = stdenvNoCC.mkDerivation {
     pname = "${pname}-github";
-    version = "unstable-2022-05-19";
+    version = "unstable-2022-03-19";
 
     src = fetchFromGitHub {
       owner = "coz-m";
