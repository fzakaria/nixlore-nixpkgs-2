From: "roy" <a365039311@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix
Date: Tue, 04 Apr 2023 22:32:07 +0000
Message-ID: <224723.patch.e35efe281904@nixpkgs.nixlore.dev>
In-Reply-To: <224723@nixpkgs.nixlore.dev>
References: <224723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224723/commits/e35efe2819042ebd32dc3323c6530799ee4b8e3a
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/x11docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/x11docker/default.nix b/pkgs/applications/virtualization/x11docker/default.nix
index c361317032ca..868e3dbb9fce 100644
--- a/pkgs/applications/virtualization/x11docker/default.nix
+++ b/pkgs/applications/virtualization/x11docker/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, nx-libs, xorg, getopt, gnugrep, gawk, ps, mount, iproute2,python3, jq, xorg, wmctrl, xdotool, xclip, xpra }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, nx-libs, xorg, getopt, gnugrep, gawk, ps, mount, iproute2,python3, jq, wmctrl, xdotool, xclip, xpra }:
 stdenv.mkDerivation rec {
   pname = "x11docker";
   version = "7.6.0";
