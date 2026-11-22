From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freescout: 1.8.252 -> 1.8.255
Date: Sun, 22 Nov 2026 04:46:25 +0000
Message-ID: <591590.patch.70ae69f6825b@nixpkgs.nixlore.dev>
In-Reply-To: <591590@nixpkgs.nixlore.dev>
References: <591590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591590/commits/70ae69f6825b710b6cca6a98abd54b7d12817469
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index 99c45502a047..b71368520e14 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.252";
+  version = "1.8.255";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-S5wGmH5maenkVl5YqTJUTLvluf/1EyQ65ThLZ3aihPA=";
+    hash = "sha256-8NPRJvCW8RK5lP2z6hhnA42gL+sNsHAbfNg5I9d0gf0=";
   };
 
   patches = [
