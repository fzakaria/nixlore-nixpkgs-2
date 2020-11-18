From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lutris: use wineStable
Date: Wed, 18 Nov 2020 18:43:20 +0000
Message-ID: <104198.patch.10895c2e99ba@nixpkgs.nixlore.dev>
In-Reply-To: <104198@nixpkgs.nixlore.dev>
References: <104198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104198/commits/10895c2e99ba3b5fc72b6e03b3dab8710dc64570
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a53dec10b1a..8c5fbe5cb2de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22202,7 +22202,7 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
 
   lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris {
     inherit (gnome3) gnome-desktop;
-    wine = wineWowPackages.staging;
+    wine = wineStable;
   };
   lutris = callPackage ../applications/misc/lutris/fhsenv.nix {
     buildFHSUserEnv = buildFHSUserEnvBubblewrap;
