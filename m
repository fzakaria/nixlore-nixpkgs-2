From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: 2.15.1 -> 2.16.1
Date: Mon, 07 Aug 2023 04:00:12 +0000
Message-ID: <247644.patch.28884cfd32dc@nixpkgs.nixlore.dev>
In-Reply-To: <247644@nixpkgs.nixlore.dev>
References: <247644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247644/commits/28884cfd32dc5124b10b885c67953f608661f5e5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6ff28eb4e651..5cb0a3c91ee2 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -208,7 +208,7 @@ in lib.makeExtensible (self: ({
     else
       nix;
 
-  stable = self.nix_2_15;
+  stable = self.nix_2_16;
 
   unstable = self.nix_2_17;
 } // lib.optionalAttrs config.allowAliases {
