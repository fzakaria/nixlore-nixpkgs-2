From: "Mika Tammi" <mika.tammi@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs-appliance: Add aarch64-linux to meta.platforms
Date: Thu, 22 Jun 2023 01:09:27 +0000
Message-ID: <239077.patch.dafea6de16b8@nixpkgs.nixlore.dev>
In-Reply-To: <239077@nixpkgs.nixlore.dev>
References: <239077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239077/commits/dafea6de16b83f15a257b23ae87d4e611b30ace1
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mika.tammi@unikie.com>
---
 pkgs/development/libraries/libguestfs/appliance.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libguestfs/appliance.nix b/pkgs/development/libraries/libguestfs/appliance.nix
index 1cedb03cb764..b8afb426a0b5 100644
--- a/pkgs/development/libraries/libguestfs/appliance.nix
+++ b/pkgs/development/libraries/libguestfs/appliance.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
     description = "VM appliance disk image used in libguestfs package";
     homepage = "https://libguestfs.org";
     license = with licenses; [ gpl2Plus lgpl2Plus ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
     hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
 }
