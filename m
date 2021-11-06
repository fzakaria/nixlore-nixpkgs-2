From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] rPackages.valse: mark broken
Date: Sat, 06 Nov 2021 00:24:35 +0000
Message-ID: <144820.patch.c9ce16ee6937@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/c9ce16ee6937c9803e33ecf0e896b1ac6265c497
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 46c88a40c14c..1f14520729d9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -837,6 +837,7 @@ let
     "rgl"
     "NetLogoR"
     "x13binary"
+    "valse"
 
     # Impure network access during build
     "waddR"
