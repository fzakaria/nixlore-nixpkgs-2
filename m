From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Fixed trailing whitespace
Date: Tue, 26 Apr 2022 16:28:01 +0000
Message-ID: <170443.patch.62eeb151055c@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/62eeb151055c8241e00c8d504590def07b5385b5
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ue5/wrapper.nix b/pkgs/games/ue5/wrapper.nix
index f8061b60279a..beacd5851164 100644
--- a/pkgs/games/ue5/wrapper.nix
+++ b/pkgs/games/ue5/wrapper.nix
@@ -163,7 +163,7 @@ in buildFHSUserEnvBubblewrap {
     mesa
   ];
 
-  multiPkgs = pkgs: with pkgs; [ 
+  multiPkgs = pkgs: with pkgs; [
     linuxPackages.nvidia_x11_beta
     vulkan-loader
     libGL
