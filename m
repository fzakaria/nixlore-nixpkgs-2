From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] all-packages.nix: remove old commented line about xracer
Date: Tue, 10 May 2022 12:30:57 +0000
Message-ID: <172331.patch.6c3d8d72e907@nixpkgs.nixlore.dev>
In-Reply-To: <172331@nixpkgs.nixlore.dev>
References: <172331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172331/commits/6c3d8d72e907b20967c3f50153ac69fe9fd8b145
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was commented in https://github.com/NixOS/nixpkgs/commit/bc913e25
in 2011
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58f520d863e5..a25bd08eca18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32355,8 +32355,6 @@ with pkgs;
   xcowsay = callPackage ../games/xcowsay { };
 
   xjump = callPackage ../games/xjump { };
-  # TODO: the corresponding nix file is missing
-  # xracer = callPackage ../games/xracer { };
 
   xmoto = callPackage ../games/xmoto { };
 
