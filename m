From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wpaperd: set platform to linux only
Date: Fri, 09 Dec 2022 14:37:45 +0000
Message-ID: <205315.patch.2bb6a27de825@nixpkgs.nixlore.dev>
In-Reply-To: <205315@nixpkgs.nixlore.dev>
References: <205315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205315/commits/2bb6a27de825cbdac4c7e083b8ebe163aeb61c7b
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wpaperd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/wpaperd/default.nix b/pkgs/tools/wayland/wpaperd/default.nix
index b2a749a29e92..433724bcf216 100644
--- a/pkgs/tools/wayland/wpaperd/default.nix
+++ b/pkgs/tools/wayland/wpaperd/default.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://github.com/danyspin97/wpaperd";
     license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ DPDmancul ];
   };
 }
