From: "Matt Carrier" <icecreammatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketbase: 0.13.4 -> 0.15.1
Date: Wed, 26 Apr 2023 01:22:20 +0000
Message-ID: <228237.patch.c5f219c0b27e@nixpkgs.nixlore.dev>
In-Reply-To: <228237@nixpkgs.nixlore.dev>
References: <228237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228237/commits/c5f219c0b27e67b3fea9950833022936ab51e4bb
X-GitHub-Login: icecreammatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pocketbase/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/pocketbase/default.nix b/pkgs/servers/pocketbase/default.nix
index e70139b00527..e3d0b2f868c9 100644
--- a/pkgs/servers/pocketbase/default.nix
+++ b/pkgs/servers/pocketbase/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "pocketbase";
-  version = "0.13.4";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "pocketbase";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-i07tgzyvv3wBZK2dNBDCxfgtWB3wfsKO/x+SZeDOtaw=";
+    sha256 = "sha256-SxtKAu+ZLMMoOYqKrg/tARw2GCNDbsceWjsHm0iXwbU=";
   };
 
-  vendorHash = "sha256-hvziOq5zyYwWcvqa23IzHXj/DT27MAcNVegYR38beJ4=";
+  vendorHash = "sha256-OknAntETXDJVl2i5ie1VwsbGmcbRWA+MJomaCIgdKDo=";
 
   # This is the released subpackage from upstream repo
   subPackages = [ "examples/base" ];
