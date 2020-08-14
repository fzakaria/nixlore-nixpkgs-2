From: "voidIess" <45292658+voidIess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renamed to geogebra6
Date: Fri, 14 Aug 2020 12:11:20 +0000
Message-ID: <95422.patch.c5c62a2bb0a1@nixpkgs.nixlore.dev>
In-Reply-To: <95422@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422/commits/c5c62a2bb0a1434926f5d6deaca33c8bf8755060
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5ded6045f75..2fad7c50b271 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25839,7 +25839,7 @@ in
   gap-full = lowPrio (gap.override { packageSet = "full"; });
 
   geogebra = callPackage ../applications/science/math/geogebra { };
-  geogebra-6 = callPackage ../applications/science/math/geogebra/geogebra6.nix { };
+  geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix { };
 
   maxima = callPackage ../applications/science/math/maxima {
     ecl = null;
