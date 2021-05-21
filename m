From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/wayland/wlrctl/default.nix
Date: Fri, 21 May 2021 00:16:40 +0000
Message-ID: <123848.patch.ae21c4657350@nixpkgs.nixlore.dev>
In-Reply-To: <123848@nixpkgs.nixlore.dev>
References: <123848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123848/commits/ae21c4657350ceb6899ad00c183861e2a31cef99
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wlrctl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/wlrctl/default.nix b/pkgs/tools/wayland/wlrctl/default.nix
index f702d32ef9a3..7e8beced8335 100644
--- a/pkgs/tools/wayland/wlrctl/default.nix
+++ b/pkgs/tools/wayland/wlrctl/default.nix
@@ -1,8 +1,9 @@
 { lib, stdenv, fetchFromSourcehut, cmake, meson, pkg-config, libxkbcommon, wayland, scdoc, ninja }:
 
 stdenv.mkDerivation rec {
-  name = "wlrctl-${version}";
+  pname = "wlrctl";
   version = "0.2.1";
+
   src = fetchFromSourcehut {
     owner = "~brocellous";
     repo = "wlrctl";
