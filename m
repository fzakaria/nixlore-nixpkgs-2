From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/41] remove fonts.nix references
Date: Mon, 20 Jun 2022 12:26:00 +0000
Message-ID: <178320.patch.4a10837bde47@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/4a10837bde47ba9eb4adc89f7a19d46ab7249492
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 8f3dba9a64a0..1260551855bf 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -22,7 +22,6 @@
 , gtk3-x11
 , sdcv
 , SDL2
-, nerdfonts
 }:
 let
 
@@ -52,8 +51,6 @@ let
     in attrs // { inherit isGit dest fetched; })
     (import ./vendored.nix);
 
-  fonts = import ./fonts.nix { inherit lib fetchurl nerdfonts; };
-
   pname = "koreader";
   version = "2022.05.1";
 
