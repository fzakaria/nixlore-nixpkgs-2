From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep.back: 0.28.0 -> 0.29.0
Date: Mon, 19 Jul 2021 08:33:43 +0000
Message-ID: <130618.patch.76c78e82b793@nixpkgs.nixlore.dev>
In-Reply-To: <130618@nixpkgs.nixlore.dev>
References: <130618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130618/commits/76c78e82b7936d5feb7f93808f4a2e7760b8c0d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnustep/back/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnustep/back/default.nix b/pkgs/desktops/gnustep/back/default.nix
index 03ef891d7102..324605832377 100644
--- a/pkgs/desktops/gnustep/back/default.nix
+++ b/pkgs/desktops/gnustep/back/default.nix
@@ -10,11 +10,11 @@
 
 gsmakeDerivation rec {
   pname = "gnustep-back";
-  version = "0.28.0";
+  version = "0.29.0";
 
   src = fetchzip {
     url = "ftp://ftp.gnustep.org/pub/gnustep/core/${pname}-${version}.tar.gz";
-    sha256 = "1nkmk7qli2ld6gw9h4kqa199i8q2m9x9d46idxh1k0rb41kf3i2c";
+    sha256 = "sha256-4n2SC68G0dpSz9nqCL5Kz76nyoRxWcRTWDwZsnMoHSM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
