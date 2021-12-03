From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] nixos/users-groups.nix: Declare dependencies
Date: Fri, 03 Dec 2021 16:06:48 +0000
Message-ID: <148456.patch.b692a9239abb@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/b692a9239abb5ff197835388b36dc2245530d864
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 34fec8284979..aea0ad1e229a 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -444,6 +444,9 @@ in {
             else cfg.security.initialRootPassword))
     ../misc/ids.nix
     ../misc/extra-arguments.nix
+    ../misc/assertions.nix
+    ../system/activation/activation-script.nix
+    ../config/system-path-core.nix
   ];
 
   ###### interface
