From: "aakropotkin" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4: 2020.1.2007551 -> 2020.1.2156517
Date: Sat, 24 Jul 2021 00:30:49 +0000
Message-ID: <131292.patch.54d3408baa9c@nixpkgs.nixlore.dev>
In-Reply-To: <131292@nixpkgs.nixlore.dev>
References: <131292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131292/commits/54d3408baa9c84da1929404e79079e0be005424f
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/p4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
index fd369601c6c4..33e7f471cb18 100644
--- a/pkgs/applications/version-management/p4/default.nix
+++ b/pkgs/applications/version-management/p4/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "p4";
-  version = "2020.1.2007551";
+  version = "2020.1.2156517";
 
   src = fetchurl {
     url = "https://cdist2.perforce.com/perforce/r20.1/bin.linux26x86_64/helix-core-server.tgz";
-    sha256 = "0ly9b838zrpp6841fzapizdd3xmria55bwfrh2j29qwxiwzqj80y";
+    sha256 = "NmXWllJk4rK1Z8rxngSOGONo2zoRMLAsUnPialbRP/I=";
   };
 
   sourceRoot = ".";
