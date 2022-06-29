From: "Kier Davis" <me@kierdavis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ckb-next: remove myself from maintainers
Date: Wed, 29 Jun 2022 13:53:03 +0000
Message-ID: <179573.patch.fe54552df7ef@nixpkgs.nixlore.dev>
In-Reply-To: <179573@nixpkgs.nixlore.dev>
References: <179573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179573/commits/fe54552df7ef0a86ae28ee60864c2a6ae482772f
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a driver for hardware I no longer own; as such, I can't test any future changes to this package.
---
 nixos/modules/hardware/ckb-next.nix  | 2 +-
 pkgs/tools/misc/ckb-next/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/ckb-next.nix b/nixos/modules/hardware/ckb-next.nix
index b2bbd77c9d7f..36dbc10e03dc 100644
--- a/nixos/modules/hardware/ckb-next.nix
+++ b/nixos/modules/hardware/ckb-next.nix
@@ -48,6 +48,6 @@ in
     };
 
     meta = {
-      maintainers = with lib.maintainers; [ kierdavis ];
+      maintainers = with lib.maintainers; [ ];
     };
   }
diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index 2566ee0a2e5f..ffe891ab9b5a 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -50,6 +50,6 @@ mkDerivation rec {
     homepage = "https://github.com/ckb-next/ckb-next";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ kierdavis ];
+    maintainers = with maintainers; [ ];
   };
 }
