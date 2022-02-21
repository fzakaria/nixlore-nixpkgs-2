From: "Matthew Wakefield" <wakefield@wehi.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Mon, 21 Feb 2022 06:11:58 +0000
Message-ID: <161169.patch.2c585b496b68@nixpkgs.nixlore.dev>
In-Reply-To: <161169@nixpkgs.nixlore.dev>
References: <161169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161169/commits/2c585b496b68b479e2a7f234b15755e9892e447d
X-GitHub-Login: genomematt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/minimap2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/minimap2/default.nix b/pkgs/applications/science/biology/minimap2/default.nix
index 78b218e2f4d4..a5458671281d 100644
--- a/pkgs/applications/science/biology/minimap2/default.nix
+++ b/pkgs/applications/science/biology/minimap2/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ zlib ];
-  
+
   makeFlags = lib.optional stdenv.isAarch64 [ "arm_neon=1" "aarch64=1" ];
 
   installPhase = ''
