From: "Pawel Peregud" <paulperegud@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framesh: 0.5.0 -> 0.6.2
Date: Mon, 13 Mar 2023 15:27:22 +0000
Message-ID: <221006.patch.6ed55eaa1911@nixpkgs.nixlore.dev>
In-Reply-To: <221006@nixpkgs.nixlore.dev>
References: <221006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221006/commits/6ed55eaa191146ffda72cda307ef86a2aef2cd06
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/framesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
index a1ded4cc7cce..bb6068ca55dc 100644
--- a/pkgs/applications/blockchains/framesh/default.nix
+++ b/pkgs/applications/blockchains/framesh/default.nix
@@ -2,10 +2,10 @@
 
 let
   pname = "framesh";
-  version = "0.5.0-beta.22";
+  version = "0.6.2";
   src = fetchurl {
     url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
-    sha256 = "sha256-/y7Pf1ADtz0CBeKKCHtSPOYvU7HCpq7hM/J4Ddq1XiA=";
+    sha256 = "sha256-nN5+6SwfHcwhePlbsXjT3qNd/d6Xqnd85NVC8vw3ehk=";
   };
 
   appimageContents = appimageTools.extractType2 {
