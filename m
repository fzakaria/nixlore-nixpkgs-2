From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/33] nixos/nixos-core.nix: Add etcActivation module
Date: Fri, 03 Dec 2021 16:06:52 +0000
Message-ID: <148456.patch.bc6808e8987e@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/bc6808e8987efceea6a0d0933a5083f6b351281d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/nixos-core.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/nixos-core.nix b/nixos/nixos-core.nix
index a729e4ef02b5..9266bc63bafb 100644
--- a/nixos/nixos-core.nix
+++ b/nixos/nixos-core.nix
@@ -16,6 +16,7 @@ in {
     };
 
     etc = ./modules/system/etc/etc.nix;
+    etcActivation = ./modules/system/etc/etc-activation.nix;
 
     users = ./modules/config/users-groups.nix;
   };
