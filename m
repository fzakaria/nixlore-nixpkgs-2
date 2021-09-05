From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsnow: 3.3.0 -> 3.3.1
Date: Sun, 05 Sep 2021 02:31:13 +0000
Message-ID: <136739.patch.15fffede7385@nixpkgs.nixlore.dev>
In-Reply-To: <136739@nixpkgs.nixlore.dev>
References: <136739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136739/commits/15fffede73855cc2ae3079372e3c0c521a713a07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xsnow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xsnow/default.nix b/pkgs/games/xsnow/default.nix
index ba0fcf784f4e..bd617196288c 100644
--- a/pkgs/games/xsnow/default.nix
+++ b/pkgs/games/xsnow/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xsnow";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchurl {
     url = "https://ratrabbit.nl/downloads/xsnow/xsnow-${version}.tar.gz";
-    sha256 = "1xnpqbamhglv7xsxzlrlpvsz6bbzlrvdpn5x2n9baww9kcrkbwjg";
+    sha256 = "sha256-3piLgcZXQicHisAqr5XxbFqAMHyK7HzU5Re0mvfOBhE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
