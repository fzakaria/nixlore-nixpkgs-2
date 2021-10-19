From: "Mazen Zahr" <alphoramc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] picom-tryone: added to all-packages.nix
Date: Tue, 19 Oct 2021 05:14:12 +0000
Message-ID: <142171.patch.89677d7edfc3@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171/commits/89677d7edfc3bc25abff893c5367f0b06dec09fb
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essential change to all-packages.nix to add entry for picom-tryone
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9752efd364ae..c63d21a2b098 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28859,6 +28859,8 @@ with pkgs;
 
   inherit (xorg) xcompmgr;
 
+  picom-tryone = callPackage ../applications/window-managers/picom-tryone {};
+
   picom = callPackage ../applications/window-managers/picom {};
 
   xd = callPackage ../applications/networking/p2p/xd {};
