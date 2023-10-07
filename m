From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnbd: 1.16.0 -> 1.16.5
Date: Sat, 07 Oct 2023 15:51:42 +0000
Message-ID: <259595.patch.2f7d98f7f723@nixpkgs.nixlore.dev>
In-Reply-To: <259595@nixpkgs.nixlore.dev>
References: <259595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259595/commits/2f7d98f7f723c08205fdecf62d6ca32d25d945b9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-5215.

List of changes:
https://gitlab.com/nbdkit/libnbd/-/commits/v1.16.5
---
 pkgs/development/libraries/libnbd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
index a125d10481cb..d03a37ed77f0 100644
--- a/pkgs/development/libraries/libnbd/default.nix
+++ b/pkgs/development/libraries/libnbd/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libnbd";
-  version = "1.16.0";
+  version = "1.16.5";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/libnbd/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
-    hash = "sha256-Tkd46NxLvGe+RpCSFdCsYrFWc3PAtXI1aCq8177jla0=";
+    hash = "sha256-lzW0BIPw+K05LbYthwvtjsWKKPYcQm5fWiBp8Ih4vw4=";
   };
 
   nativeBuildInputs = [
