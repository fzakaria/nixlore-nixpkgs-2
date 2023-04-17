From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcpdump: 4.99.3 -> 4.99.4
Date: Mon, 17 Apr 2023 18:52:49 +0000
Message-ID: <226691.patch.56a917d2ecc0@nixpkgs.nixlore.dev>
In-Reply-To: <226691@nixpkgs.nixlore.dev>
References: <226691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226691/commits/56a917d2ecc0742bd762dae0b0daa51397e97b1c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-1801 (the vulnerable feature is not enabled by default).

https://git.tcpdump.org/tcpdump/blob/tcpdump-4.99.4:/CHANGES
(cherry picked from commit 3d9103c362d47b7730fb7ff3ef7d0e7f9c5356fc)
---
 pkgs/tools/networking/tcpdump/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
index c8cebd53856e..c907c6d6f574 100644
--- a/pkgs/tools/networking/tcpdump/default.nix
+++ b/pkgs/tools/networking/tcpdump/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tcpdump";
-  version = "4.99.3";
+  version = "4.99.4";
 
   src = fetchurl {
     url = "http://www.tcpdump.org/release/tcpdump-${version}.tar.gz";
-    sha256 = "sha256-rXWm7T3A2XMpRbLlSDy0Hci0tSihaTFeSZxoYZUuc7M=";
+    hash = "sha256-AjIjG7LynWvyQm5woIp+DGOg1ZqbRIY7f14jV6bkn+o=";
   };
 
   postPatch = ''
