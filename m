From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchmail: 6.4.27 -> 6.4.28
Date: Tue, 08 Mar 2022 10:03:51 +0000
Message-ID: <163296.patch.e888469fd396@nixpkgs.nixlore.dev>
In-Reply-To: <163296@nixpkgs.nixlore.dev>
References: <163296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163296/commits/e888469fd396bfe2654e7a13ad5f3fb4ce8737ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fetchmail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/fetchmail/default.nix b/pkgs/applications/misc/fetchmail/default.nix
index 1f67c40561f5..546fc29dfbbd 100644
--- a/pkgs/applications/misc/fetchmail/default.nix
+++ b/pkgs/applications/misc/fetchmail/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fetchmail";
-  version = "6.4.27";
+  version = "6.4.28";
 
   src = fetchurl {
     url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
-    sha256 = "sha256-nmT55x95jPH+Ini4Ti9YgLgGUnwMAgaSXAhszReRE9w=";
+    sha256 = "sha256-oAP5rIi/CDojLJRR718/iEc/rSx/KCLT90VabTK8Opc=";
   };
 
   buildInputs = [ openssl ];
