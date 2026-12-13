From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dartsim: 6.20.3 -> 6.20.4
Date: Sun, 13 Dec 2026 05:08:57 +0000
Message-ID: <601689.patch.c1a5fe01883e@nixpkgs.nixlore.dev>
In-Reply-To: <601689@nixpkgs.nixlore.dev>
References: <601689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601689/commits/c1a5fe01883e11cbed65f47a9d487f679096e553
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 9419c2a3d72b..61e08c9b955a 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -45,13 +45,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dartsim";
-  version = "6.20.3";
+  version = "6.20.4";
 
   src = fetchFromGitHub {
     owner = "dartsim";
     repo = "dart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hOFJEV3cWo83QrBIMSYY27Mb0WCsQj7bBNa2B2TW0ME=";
+    hash = "sha256-FyhqwUSVqzR+a+D8m5BxDucgXh3JeyDEDccbM+qM4xc=";
   };
 
   buildFlags =
