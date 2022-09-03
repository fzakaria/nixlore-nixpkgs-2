From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmonadctl: 0.17.0 -> 0.17.1
Date: Sat, 03 Sep 2022 20:21:26 +0000
Message-ID: <189648.patch.4d7cfc09aadc@nixpkgs.nixlore.dev>
In-Reply-To: <189648@nixpkgs.nixlore.dev>
References: <189648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189648/commits/4d7cfc09aadcab669faae2340af9e83b8bc6c370
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/xmonad/xmonadctl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/xmonad/xmonadctl.nix b/pkgs/applications/window-managers/xmonad/xmonadctl.nix
index da1e414d8416..b6752d699291 100644
--- a/pkgs/applications/window-managers/xmonad/xmonadctl.nix
+++ b/pkgs/applications/window-managers/xmonad/xmonadctl.nix
@@ -3,13 +3,13 @@
 let xmonadctlEnv = ghcWithPackages (self: [ self.xmonad-contrib self.X11 ]);
 in stdenv.mkDerivation rec {
   pname = "xmonadctl";
-  version = "0.17.0";
+  version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "xmonad";
     repo = "xmonad-contrib";
     rev = "v${version}";
-    sha256 = "142ycg7dammq98drimv6xbih8dla9qindxds9fgkspmrrils3sar";
+    sha256 = "sha256-KsotlGCqhJ/zJ8YZn0KIyx8/SuoLaTa2gK4Uxgq21fM=";
   };
 
   installPhase = ''
