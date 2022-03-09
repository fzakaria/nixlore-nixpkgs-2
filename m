From: "Daniel Martin" <consume.noise@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uboot: add bartsch to maintainers
Date: Wed, 09 Mar 2022 11:07:36 +0000
Message-ID: <163429.patch.18ffc28a0f03@nixpkgs.nixlore.dev>
In-Reply-To: <163429@nixpkgs.nixlore.dev>
References: <163429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163429/commits/18ffc28a0f03f3f282aed1b1cfeab47447590b9a
X-GitHub-Login: bartsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 5d7a344088ef..bbcd3de31f69 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -111,7 +111,7 @@ let
       homepage = "http://www.denx.de/wiki/U-Boot/";
       description = "Boot loader for embedded systems";
       license = licenses.gpl2;
-      maintainers = with maintainers; [ dezgeg samueldr lopsided98 ];
+      maintainers = with maintainers; [ bartsch dezgeg samueldr lopsided98 ];
     } // extraMeta;
   } // removeAttrs args [ "extraMeta" ]);
 in {
