From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimdow: 0.7.36->0.7.37
Date: Wed, 30 Aug 2023 11:46:37 +0000
Message-ID: <252331.patch.2caecb570b1d@nixpkgs.nixlore.dev>
In-Reply-To: <252331@nixpkgs.nixlore.dev>
References: <252331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252331/commits/2caecb570b1d46354998a321a3b08b5738a3d745
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/nimdow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/nimdow/default.nix b/pkgs/applications/window-managers/nimdow/default.nix
index 0887a9b33dc14..b998247c96e4f 100644
--- a/pkgs/applications/window-managers/nimdow/default.nix
+++ b/pkgs/applications/window-managers/nimdow/default.nix
@@ -1,14 +1,14 @@
 { lib, fetchFromGitHub, nimPackages, libX11, libXft, libXinerama }:
 nimPackages.buildNimPackage rec {
   pname = "nimdow";
-  version = "0.7.36";
 
+  version = "0.7.37";
 
   src = fetchFromGitHub {
     owner = "avahe-kellenberger";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-+36wxKgboOd3HvGnD555WySzJWGL39DaFXmIaFYtSN8=";
+    hash = "sha256-930wDS0UW65QzpUHHOuM25oi/OhFmG0Q7N05ftu7XlI=";
   };
 
 
