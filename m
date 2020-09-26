From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systrayhelper: 0.0.4 -> 0.0.5
Date: Sat, 26 Sep 2020 22:55:22 +0000
Message-ID: <98892.patch.4ddd0f41700e@nixpkgs.nixlore.dev>
In-Reply-To: <98892@nixpkgs.nixlore.dev>
References: <98892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98892/commits/4ddd0f41700e2c3b190b619fd342c18f56781e30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/systrayhelper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/systrayhelper/default.nix b/pkgs/tools/misc/systrayhelper/default.nix
index 8433866928a0..aae69d8ad394 100644
--- a/pkgs/tools/misc/systrayhelper/default.nix
+++ b/pkgs/tools/misc/systrayhelper/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   pname = "systrayhelper";
-  version = "0.0.4";
+  version = "0.0.5";
   rev = "ded1f2ed4d30f6ca2c89a13db0bd3046c6d6d0f9";
 
   goPackagePath = "github.com/ssbc/systrayhelper";
@@ -11,7 +11,7 @@ buildGoPackage rec {
     rev = "v${version}";
     owner = "ssbc";
     repo = "systrayhelper";
-    sha256 = "1iq643brha5q6w2v1hz5l3d1z0pqzqr43gpwih4cnx3m5br0wg2k";
+    sha256 = "0bn3nf43m89qmh8ds5vmv0phgdz32idz1zisr47jmvqm2ky1a45s";
   };
 
   # re date: https://github.com/NixOS/nixpkgs/pull/45997#issuecomment-418186178
