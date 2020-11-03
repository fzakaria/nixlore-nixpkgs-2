From: "alfianguide" <alfianguide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove xim.patch opts dmenu from top-level
Date: Tue, 03 Nov 2020 00:21:46 +0000
Message-ID: <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
In-Reply-To: <102559@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559/commits/3e321a2d9a00b62e40dcf9bbd52b63be2c4d3ae5
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2ef1787c445..d348e53038eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20653,7 +20653,7 @@ in
   djview4 = pkgs.djview;
 
   dmenu = callPackage ../applications/misc/dmenu {
-    patches = config.dmenu.patches or [ ../applications/misc/dmenu/xim.patch ];
+    patches = config.dmenu.patches or [ ];
   };
   dmenu-wayland = callPackage ../applications/misc/dmenu/wayland.nix {};
 
