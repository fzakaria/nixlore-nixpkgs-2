From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/redis: fixup cosmetics
Date: Thu, 16 Jul 2020 15:03:39 +0000
Message-ID: <93277.patch.6f4452d83719@nixpkgs.nixlore.dev>
In-Reply-To: <93277@nixpkgs.nixlore.dev>
References: <93277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93277/commits/6f4452d83719bef5e5b6e6cc6c2eadbccfb6f5e9
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index ec9ba378fab7..dabcab023e27 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -248,8 +248,8 @@ in
         User = "redis";
         Group = "redis";
 
-        AmbientCapabilities = "";
-        CapabilityBoundingSet = "";
+        AmbientCapabilities = [];
+        CapabilityBoundingSet = [];
         DevicePolicy = "closed";
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
@@ -267,7 +267,7 @@ in
         ProtectKernelTunables = true;
         ProtectSystem = "strict";
         RemoveIPC = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
