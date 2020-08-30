From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/transmission: remove SystemCallErrorNumber= to raise errors
Date: Sun, 30 Aug 2020 04:47:43 +0000
Message-ID: <96655.patch.90877765d34c@nixpkgs.nixlore.dev>
In-Reply-To: <96655@nixpkgs.nixlore.dev>
References: <96655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96655/commits/90877765d34cef78609ba82eae59818d69bcaea6
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 61e8cfe44f64..d5c62550ecef 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -348,7 +348,6 @@ in
           "quotactl"
         ];
         SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
       };
     };
 
