From: "Pogobanane" <aenderboy@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] map: rename map-cmd
Date: Mon, 06 Jun 2022 13:30:47 +0000
Message-ID: <176552.patch.9b9faa5bf85b@nixpkgs.nixlore.dev>
In-Reply-To: <176552@nixpkgs.nixlore.dev>
References: <176552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176552/commits/9b9faa5bf85be51d158848a8e74a711fa760802f
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

naming conflict with builtin fn map would create problems
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bad2fc9d2f40..3de831056727 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2980,7 +2980,7 @@ with pkgs;
 
   clac = callPackage ../tools/misc/clac {};
 
-  map = callPackage ../tools/misc/map {};
+  map-cmd = callPackage ../tools/misc/map {};
 
   clash = callPackage ../tools/networking/clash {
     buildGoModule = buildGo118Module;
