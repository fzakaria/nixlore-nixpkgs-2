From: "Ales Huzik" <ahuzik@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snapper-gui: clarify license: gpl2 -> gpl2Plus
Date: Sun, 17 Jan 2021 07:37:25 +0000
Message-ID: <109604.patch.db0fddeb5401@nixpkgs.nixlore.dev>
In-Reply-To: <109604@nixpkgs.nixlore.dev>
References: <109604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109604/commits/db0fddeb5401a0e6dcf40edb278daa6314acda85
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/snapper-gui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/snapper-gui/default.nix b/pkgs/applications/misc/snapper-gui/default.nix
index 1746ad3f739d..e41860551fcd 100644
--- a/pkgs/applications/misc/snapper-gui/default.nix
+++ b/pkgs/applications/misc/snapper-gui/default.nix
@@ -42,7 +42,7 @@ python3Packages.buildPythonApplication rec {
       and revert changes. Currently works with btrfs, ext4 and thin-provisioned LVM volumes.
     '';
     homepage = "https://github.com/ricardomv/snapper-gui";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ ahuzik ];
   };
