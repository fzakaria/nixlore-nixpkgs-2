From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/5]_nixVersions.stable:_nix=5F2=5F8_->_nix=5F2=5F9_=17?=
Date: Mon, 30 May 2022 23:41:51 +0000
Message-ID: <175541.patch.7d6eeeb3d0bc@nixpkgs.nixlore.dev>
In-Reply-To: <175541@nixpkgs.nixlore.dev>
References: <175541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175541/commits/7d6eeeb3d0bc69a2f7fc8d2603dc7564f1fad6e0
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 959c463745d9..780a302bcd63 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -90,7 +90,7 @@ in lib.makeExtensible (self: {
     sha256 = "sha256-W6aTsTpCTb+vXQEXDjnKqetOuJmEfSuK2CXvAMqwo74=";
   };
 
-  stable = self.nix_2_8;
+  stable = self.nix_2_9;
 
   unstable = lib.lowPrio (common rec {
     version = "2.8";
