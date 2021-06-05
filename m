From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix sha256
Date: Sat, 05 Jun 2021 21:48:39 +0000
Message-ID: <125855.patch.b05b87b54ca0@nixpkgs.nixlore.dev>
In-Reply-To: <125855@nixpkgs.nixlore.dev>
References: <125855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125855/commits/b05b87b54ca036bab3bacf9e385595c6f56fa1b5
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/emulators/dolphin-emu/master.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
index 29c02d80ba02..df63334660ce 100644
--- a/pkgs/misc/emulators/dolphin-emu/master.nix
+++ b/pkgs/misc/emulators/dolphin-emu/master.nix
@@ -27,7 +27,7 @@ in stdenv.mkDerivation rec {
     owner = "dolphin-emu";
     repo = "dolphin";
     rev = "2f8c9a77356b8eac8fdff0e9312fe2a8896c92b5";
-    sha256 = "0aw67drwsbswqcg18y1rx3di3hcq03pn7idk8s0mfi7sa8wja9i4";
+    sha256 = "0kg85jd58086argvljz8blhqfhfj716hp9jlr1vr593xp2vni2xl";
   };
 
   nativeBuildInputs = [ cmake pkg-config ]
