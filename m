From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dxvk: 1.10 -> 1.10.1
Date: Wed, 09 Mar 2022 16:47:37 +0000
Message-ID: <163474.patch.2f4eedc4017a@nixpkgs.nixlore.dev>
In-Reply-To: <163474@nixpkgs.nixlore.dev>
References: <163474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163474/commits/2f4eedc4017a82a88b3dbc4d4b98fb1b1dcf299c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/dxvk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/dxvk/default.nix b/pkgs/misc/dxvk/default.nix
index 79f4b1af83c1..7c466b44ae6b 100644
--- a/pkgs/misc/dxvk/default.nix
+++ b/pkgs/misc/dxvk/default.nix
@@ -21,8 +21,8 @@ let
     darwin = { inherit (default) rev hash version; };
     default = {
       rev = "v${self.version}";
-      hash = "sha256-/zH6vER/6s/d+Tt181UJOa97sqdkJyKGw6E36+1owzQ=";
-      version = "1.10";
+      hash = "sha256-+6PkrkamSvhCaGj2tq+RXri/yQ7vs0cAqgdRAFtU8UA=";
+      version = "1.10.1";
     };
   };
 
