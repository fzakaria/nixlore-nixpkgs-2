From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/snapper/test: fix, make compliant with new config scheme
Date: Sun, 18 Jun 2023 14:27:05 +0000
Message-ID: <238428.patch.42a6b41e33ca@nixpkgs.nixlore.dev>
In-Reply-To: <238428@nixpkgs.nixlore.dev>
References: <238428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238428/commits/42a6b41e33ca888149dc65708722a7e3d93194e3
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/snapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/snapper.nix b/nixos/tests/snapper.nix
index 651adc8934d3..674523584fda 100644
--- a/nixos/tests/snapper.nix
+++ b/nixos/tests/snapper.nix
@@ -15,7 +15,7 @@ import ./make-test-python.nix ({ ... }:
         fsType = "btrfs";
       };
     };
-    services.snapper.configs.home.subvolume = "/home";
+    services.snapper.configs.home.SUBVOLUME = "/home";
     services.snapper.filters = "/nix";
   };
 
