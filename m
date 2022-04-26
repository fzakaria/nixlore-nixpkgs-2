From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Fixed whitespace
Date: Tue, 26 Apr 2022 16:28:00 +0000
Message-ID: <170443.patch.ac1cc30f63a2@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/ac1cc30f63a225cb3b7426976b096c421de25f79
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ue5/wrapper.nix b/pkgs/games/ue5/wrapper.nix
index a1e6b54097d8..f8061b60279a 100644
--- a/pkgs/games/ue5/wrapper.nix
+++ b/pkgs/games/ue5/wrapper.nix
@@ -163,7 +163,7 @@ in buildFHSUserEnvBubblewrap {
     mesa
   ];
 
-  multiPkgs =  pkgs: with pkgs; [ 
+  multiPkgs = pkgs: with pkgs; [ 
     linuxPackages.nvidia_x11_beta
     vulkan-loader
     libGL
