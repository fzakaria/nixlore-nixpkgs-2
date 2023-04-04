From: "roy" <a365039311@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix build failed
Date: Tue, 04 Apr 2023 22:32:06 +0000
Message-ID: <224723.patch.a54a6333a2a8@nixpkgs.nixlore.dev>
In-Reply-To: <224723@nixpkgs.nixlore.dev>
References: <224723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224723/commits/a54a6333a2a8211c3b4275785aca80e76a4afd6c
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/x11docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/x11docker/default.nix b/pkgs/applications/virtualization/x11docker/default.nix
index 7c71092bc076..c361317032ca 100644
--- a/pkgs/applications/virtualization/x11docker/default.nix
+++ b/pkgs/applications/virtualization/x11docker/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, nx-libs, xorg, getopt, gnugrep, gawk, ps, mount, iproute2,python3, jq, xorg.libxcvt, wmctrl, xdotool, xclip, xpra }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, nx-libs, xorg, getopt, gnugrep, gawk, ps, mount, iproute2,python3, jq, xorg, wmctrl, xdotool, xclip, xpra }:
 stdenv.mkDerivation rec {
   pname = "x11docker";
   version = "7.6.0";
