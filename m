From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] lib.nixos: Add users module
Date: Fri, 03 Dec 2021 16:06:50 +0000
Message-ID: <148456.patch.226d20e3e775@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/226d20e3e775047aeb9dc2b91a298f9f2aedcd82
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/nixos-core.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/nixos-core.nix b/nixos/nixos-core.nix
index 4ce67b894743..a729e4ef02b5 100644
--- a/nixos/nixos-core.nix
+++ b/nixos/nixos-core.nix
@@ -16,6 +16,8 @@ in {
     };
 
     etc = ./modules/system/etc/etc.nix;
+
+    users = ./modules/config/users-groups.nix;
   };
 
   evalModules = {
