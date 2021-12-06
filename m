From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opsdroid: fix hash for v0.25.0
Date: Mon, 06 Dec 2021 13:51:44 +0000
Message-ID: <149015.patch.6e542e3881ea@nixpkgs.nixlore.dev>
In-Reply-To: <149015@nixpkgs.nixlore.dev>
References: <149015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149015/commits/6e542e3881ead8c3f606039dc7ac381730dfcbf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/opsdroid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/opsdroid/default.nix b/pkgs/applications/networking/opsdroid/default.nix
index 62db238fb0ec..ff6760d3daaf 100644
--- a/pkgs/applications/networking/opsdroid/default.nix
+++ b/pkgs/applications/networking/opsdroid/default.nix
@@ -8,7 +8,7 @@ python3Packages.buildPythonPackage rec {
     owner = "opsdroid";
     repo = "opsdroid";
     rev = "v${version}";
-    sha256 = "0ccxslgy8a18xz9yqcw6y6h93scaif1dbwylyafam635yrbmxv04";
+    sha256 = "0f32jf2rds9543akysxinf3hsgzr0w880xwcrcm1r2r0nhp8b8s5";
   };
 
   disabled = !python3Packages.isPy3k;
