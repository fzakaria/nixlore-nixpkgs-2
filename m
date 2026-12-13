From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: 26.10.7 -> 26.10.8
Date: Sun, 13 Dec 2026 19:16:37 +0000
Message-ID: <601976.patch.642056daee89@nixpkgs.nixlore.dev>
In-Reply-To: <601976@nixpkgs.nixlore.dev>
References: <601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601976/commits/642056daee89e4cb5c0908a33a78bcce2afeac93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextflow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
index 585ced8ef04e..5216104d6a00 100644
--- a/pkgs/by-name/ne/nextflow/package.nix
+++ b/pkgs/by-name/ne/nextflow/package.nix
@@ -19,7 +19,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextflow";
-  version = "26.10.7";
+  version = "26.10.8";
 
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextflow-io";
     repo = "nextflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Grujc91Q5q2aU9xX0hxQt02d6h4auDq5GS+vEmxR4M=";
+    hash = "sha256-ZX9KzG7GnskmR+gtwri7dJkiokrf2yPGT4Toz+fczZ4=";
   };
 
   buildInputs = [
