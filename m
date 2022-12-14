From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.bip_utils: mark broken
Date: Wed, 14 Dec 2022 23:09:29 +0000
Message-ID: <206150.patch.2d3f7ec6f584@nixpkgs.nixlore.dev>
In-Reply-To: <206150@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150/commits/2d3f7ec6f584a78a9ac781199dfb9464bdc2d0d8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bip_utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
index ec351457a222..017f8f14668d 100644
--- a/pkgs/development/python-modules/bip_utils/default.nix
+++ b/pkgs/development/python-modules/bip_utils/default.nix
@@ -47,5 +47,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/ebellocchia/bip_utils";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ prusnak stargate01 ];
+    # requires coincurve < 18.0.0
+    broken = true;
   };
 }
