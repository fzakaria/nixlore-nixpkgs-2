From: "Jonathan Strickland" <djanatyn@zubkoland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] linuxPackages.gvusb2: fix licenses
Date: Sat, 16 Jan 2021 19:08:34 +0000
Message-ID: <109560.patch.9cea2e994cae@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/9cea2e994cae44588c72ce9f8b0685f12ee3048b
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/linux/gvusb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
index b795341fdeb6..378b340cfde4 100644
--- a/pkgs/os-specific/linux/gvusb2/default.nix
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -32,7 +32,7 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A linux driver for the IO-DATA GV-USB2 SD capture device";
     homepage = "https://github.com/Isaac-Lozano/GV-USB2-Driver";
-    license = licenses.gpl2;
+    license = with licenses [ bsd3 gpl2Only ];
     maintainers = with maintainers; [ djanatyn ];
     platforms = platforms.linux;
   };
