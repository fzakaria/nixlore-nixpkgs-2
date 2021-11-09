From: "Thiago Franco de Moraes" <totonixsame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwayland: 21.1.2 -> 21.1.3
Date: Tue, 09 Nov 2021 20:34:06 +0000
Message-ID: <145248.patch.a6cf43d8208d@nixpkgs.nixlore.dev>
In-Reply-To: <145248@nixpkgs.nixlore.dev>
References: <145248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145248/commits/a6cf43d8208d069ccb6a89c38e91779e05e786ad
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/xwayland.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index 84df46605fa5..7db47f4bf764 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -43,10 +43,10 @@
 stdenv.mkDerivation rec {
 
   pname = "xwayland";
-  version = "21.1.2";
+  version = "21.1.3";
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/${pname}-${version}.tar.xz";
-    sha256 = "sha256-uBy91a1guLetjD7MfsKijJvwIUSGcHNc67UB8Ivr0Ys=";
+    sha256 = "sha256-68J1fzn9TH2xZU/YZZFYnCEaogFy1DpU93rlZ87b+KI=";
   };
 
   depsBuildBuild = [
