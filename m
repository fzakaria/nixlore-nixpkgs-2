From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oasdiff: 1.41.0 -> 1.43.0
Date: Sun, 13 Dec 2026 06:02:16 +0000
Message-ID: <601708.patch.04f7f5a8a28a@nixpkgs.nixlore.dev>
In-Reply-To: <601708@nixpkgs.nixlore.dev>
References: <601708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601708/commits/04f7f5a8a28a943fd5a0f19f9afb69aff9c739e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oasdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
index 862388adbb63..36d94b11feab 100644
--- a/pkgs/by-name/oa/oasdiff/package.nix
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "oasdiff";
-  version = "1.41.0";
+  version = "1.43.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "oasdiff";
     repo = "oasdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gVFdW2KMC1aLgLCu2/onlPOBjCNfac48STiCQGHz3lE=";
+    hash = "sha256-wyqwE/U7yhTd+E3wc7LAcOFVKB7nbRoETmcUasMEvOg=";
   };
 
-  vendorHash = "sha256-m3UkwtNVJNFXqhJ0iT1nqcGAA9vsXSQGqan6+cXCKCY=";
+  vendorHash = "sha256-p+cX/UKgM7GkymBoWdyRcS4l9CPUygduRe7SQp2PuiA=";
 
   subPackages = [ "." ];
 
