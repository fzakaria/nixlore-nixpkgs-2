From: "Philipp Woelfel" <woelfel@ucalgary.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] Fixed libgccjit
Date: Sun, 23 Jan 2022 08:00:25 +0000
Message-ID: <156274.patch.822f4d5c9f5c@nixpkgs.nixlore.dev>
In-Reply-To: <156274@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274/commits/822f4d5c9f5cbfb655d0dc172668765155db01dc
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8cb3bd6f3d0..ccd9cd3c7afa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24243,12 +24243,12 @@ with pkgs;
 
   pdfstudio = import ../applications/misc/pdfstudio {
     program = "pdfstudio";
-    inherit callPackage fetchurl pkgs;
+    inherit callPackage fetchurl libgccjit;
   };
 
   pdfstudioviewer = import ../applications/misc/pdfstudio {
     program = "pdfstudioviewer";
-    inherit callPackage fetchurl pkgs;
+    inherit callPackage fetchurl libgccjit;
   };
 
   aeolus = callPackage ../applications/audio/aeolus { };
