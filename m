From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tribler: Mark as broken
Date: Wed, 17 Mar 2021 18:33:51 +0000
Message-ID: <116653.patch.c74cd3e15848@nixpkgs.nixlore.dev>
In-Reply-To: <116653@nixpkgs.nixlore.dev>
References: <116653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116653/commits/c74cd3e15848dc16826f48451a032ac91b2d68da
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/tribler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
index 6e2533621e6c..3aa5b4a8da82 100644
--- a/pkgs/applications/networking/p2p/tribler/default.nix
+++ b/pkgs/applications/networking/p2p/tribler/default.nix
@@ -85,5 +85,6 @@ stdenv.mkDerivation rec {
     description = "A completely decentralised P2P filesharing client based on the Bittorrent protocol";
     license = licenses.lgpl21;
     platforms = platforms.linux;
+    broken = true; # 2021-03-17 see https://github.com/NixOS/nixpkgs/issues/93053
   };
 }
