From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xwayland: 22.1.1 -> 22.1.3
Date: Sat, 23 Jul 2022 19:26:53 +0000
Message-ID: <182632.patch.fcfd8d87882e@nixpkgs.nixlore.dev>
In-Reply-To: <182632@nixpkgs.nixlore.dev>
References: <182632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182632/commits/fcfd8d87882e924479ba3395c02c701c041511c9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump:
22.1.3:
- fix two XKB security vulnerabilities
22.1.2:
- fix an invalid pointer access in drm_lease_handle_device
- Add and set RANDR emulation

(cherry picked from commit 21a1bff4638b812d74c9bb125b57ed2b1d2f27c4)
---
 pkgs/servers/x11/xorg/xwayland.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
index 97414481a915..50210a791029 100644
--- a/pkgs/servers/x11/xorg/xwayland.nix
+++ b/pkgs/servers/x11/xorg/xwayland.nix
@@ -44,10 +44,10 @@
 stdenv.mkDerivation rec {
 
   pname = "xwayland";
-  version = "22.1.1";
+  version = "22.1.3";
   src = fetchurl {
     url = "mirror://xorg/individual/xserver/${pname}-${version}.tar.xz";
-    sha256 = "sha256-9dDgujfhm7h8YvYdpZcL0gSTnyEgYglkvtTMhJW6plc=";
+    sha256 = "sha256-pxLre84yzZNN82gUtd0EaqZwiZwW/pjyr7ADV4+GocU=";
   };
 
   depsBuildBuild = [
