From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] etesync-dav: spaces
Date: Sun, 11 Dec 2022 20:44:06 +0000
Message-ID: <205675.patch.b8a839e5f60f@nixpkgs.nixlore.dev>
In-Reply-To: <205675@nixpkgs.nixlore.dev>
References: <205675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205675/commits/b8a839e5f60f15272a59f01cb8a13cad9325a4ad
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/etesync-dav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index bda6ba781d0d..f525fd32e691 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -13,11 +13,11 @@ let
           inherit version;
           sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
         };
-	doCheck = false;
+        doCheck = false;
         disabledTests = [
           "test_outside_request"
         ];
-	patches = [ ];
+        patches = [ ];
       });
     };
   };
