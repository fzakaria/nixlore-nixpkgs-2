From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] linuxPackages.gvusb2: fix syntax
Date: Sat, 16 Jan 2021 19:08:38 +0000
Message-ID: <109560.patch.36685f0c18f3@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/36685f0c18f3466518cc892332c2487ef623a952
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gvusb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
index af17c1ac2ce7..f1b6260952d7 100644
--- a/pkgs/os-specific/linux/gvusb2/default.nix
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -32,7 +32,7 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A linux driver for the IO-DATA GV-USB2 SD capture device";
     homepage = "https://github.com/Isaac-Lozano/GV-USB2-Driver";
-    license = with licenses [ bsd3 gpl2Only ];
+    license = with licenses; [ bsd3 gpl2Only ];
     maintainers = with maintainers; [ djanatyn ];
     platforms = platforms.linux;
   };
