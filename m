From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/syncoid: Drop ~[at]sync from the systemcallfilter to avoid coredumps
Date: Thu, 22 Jul 2021 17:01:27 +0000
Message-ID: <131118.patch.a9d29a1d0dda@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118/commits/a9d29a1d0ddaad92dd0db5fa913ff714f0e37ebe
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/syncoid.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 61a905a488ac..73b01d4b53fa 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -301,7 +301,6 @@ in
                 "~@privileged"
                 "~@resources"
                 "~@setuid"
-                "~@sync"
                 "~@timer"
               ];
               SystemCallArchitectures = "native";
