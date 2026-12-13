From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croaring: 5.6.0 -> 5.6.1
Date: Sun, 13 Dec 2026 16:52:46 +0000
Message-ID: <601929.patch.09b3f0dc111e@nixpkgs.nixlore.dev>
In-Reply-To: <601929@nixpkgs.nixlore.dev>
References: <601929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601929/commits/09b3f0dc111e0b041148320a8722c8a9e5eb22e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croaring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/croaring/package.nix b/pkgs/by-name/cr/croaring/package.nix
index 46fbba9844cd..088b2c5ce5b0 100644
--- a/pkgs/by-name/cr/croaring/package.nix
+++ b/pkgs/by-name/cr/croaring/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "croaring";
-  version = "5.6.0";
+  version = "5.6.1";
 
   src = fetchFromGitHub {
     owner = "RoaringBitmap";
     repo = "CRoaring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6tJLb3UIBBzIpJ54S+1FdtFYKF1N1hv7YwSJtdieadg=";
+    hash = "sha256-b1DxAM8X5mDhBvzuFII0Vs+MpIghKOF9INKrhM7xsWo=";
   };
 
   # roaring.pc.in cannot handle absolute CMAKE_INSTALL_*DIRs, nor
