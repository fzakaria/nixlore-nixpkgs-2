From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitex: 0.2.7 -> 0.2.8
Date: Sun, 13 Dec 2026 03:38:00 +0000
Message-ID: <601661.patch.837b007d59eb@nixpkgs.nixlore.dev>
In-Reply-To: <601661@nixpkgs.nixlore.dev>
References: <601661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601661/commits/837b007d59eb73ed064aa00c406a65a88ee49405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mitex/package.nix b/pkgs/by-name/mi/mitex/package.nix
index beb82d33286c..cffbd0104af7 100644
--- a/pkgs/by-name/mi/mitex/package.nix
+++ b/pkgs/by-name/mi/mitex/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitex";
-  version = "0.2.7";
+  version = "0.2.8";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mitex-rs";
     repo = "mitex";
     tag = finalAttrs.version;
-    hash = "sha256-LoGgRiIQQEKvyYIVjvEjg7OuzDl5hmPsrnunDMPfPLI=";
+    hash = "sha256-0Dbsj5LhB7s92unREqU7/z/nCo2u4oE09/foCVhmK+s=";
   };
 
-  cargoHash = "sha256-Y/RCUAPohQ7lKPUM07zXM/2/RQpqUmF7cr19GUVVk4Y=";
+  cargoHash = "sha256-6gzy8qAMIRs2wpxFxb79bMab9BpTUtW43zB91DUoedM=";
 
   nativeBuildInputs = [ typst ];
 
