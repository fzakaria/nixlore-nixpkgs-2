From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svdtools: 0.3.1 -> 0.3.2
Date: Sun, 01 Oct 2023 16:45:14 +0000
Message-ID: <258439.patch.c76372088968@nixpkgs.nixlore.dev>
In-Reply-To: <258439@nixpkgs.nixlore.dev>
References: <258439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258439/commits/c763720889682e18a65251200fc2b5adf8937db0
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/svdtools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/embedded/svdtools/default.nix b/pkgs/development/embedded/svdtools/default.nix
index 036baa56430e..6e50bd159265 100644
--- a/pkgs/development/embedded/svdtools/default.nix
+++ b/pkgs/development/embedded/svdtools/default.nix
@@ -5,14 +5,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "svdtools";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchCrate {
     inherit version pname;
-    hash = "sha256-oj09Huy38Nf7L6SSM5CIq2rzATrFB5FcTntXqB2dZHE=";
+    hash = "sha256-gp2AN68X7UpTHlySA84jYc/qTnUvNDRo4Qptj4oZfj8=";
   };
 
-  cargoHash = "sha256-lZk8QChDLfhv3iB0INGKgS5tM/ETdpdUpbq6egPS1uI=";
+  cargoHash = "sha256-7d2LuouhPfSi/h7si3IFCHRuRvsTNArK5L0JSewCfUQ=";
 
   meta = with lib; {
     description = "Tools to handle vendor-supplied, often buggy SVD files";
