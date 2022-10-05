From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blightmud: remove unused derivation arg.
Date: Wed, 05 Oct 2022 00:39:07 +0000
Message-ID: <194525.patch.deed43a7257e@nixpkgs.nixlore.dev>
In-Reply-To: <194525@nixpkgs.nixlore.dev>
References: <194525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194525/commits/deed43a7257ea861e00d627b98f0e62d2072d790
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/blightmud/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/blightmud/default.nix b/pkgs/games/blightmud/default.nix
index b1c92f32b299..1937f84f88f7 100644
--- a/pkgs/games/blightmud/default.nix
+++ b/pkgs/games/blightmud/default.nix
@@ -6,7 +6,6 @@
 , alsa-lib
 , openssl
 , withTTS ? false
-, llvmPackages
 , speechd
 }:
 
