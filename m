From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/tools/misc/ckb-next/default.nix
Date: Tue, 26 Oct 2021 14:44:09 +0000
Message-ID: <143023.patch.7c2587396c8b@nixpkgs.nixlore.dev>
In-Reply-To: <143023@nixpkgs.nixlore.dev>
References: <143023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143023/commits/7c2587396c8b05c9a606947a1d51df394d287927
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb-next/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index bf67b4b8f896..09caf07fcc0f 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -1,6 +1,7 @@
 { lib, mkDerivation, fetchFromGitHub, substituteAll, udev, stdenv
 , pkg-config, qtbase, cmake, zlib, kmod, libXdmcp, qttools, qtx11extras, libdbusmenu
-, enableLibpulseaudio ? stdenv.isLinux, libpulseaudio ? null }:
+, enableLibpulseaudio ? stdenv.isLinux, libpulseaudio
+}:
 
 mkDerivation rec {
   version = "0.4.4";
