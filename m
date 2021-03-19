From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] puredata: 0.50-2 -> 0.51-4
Date: Fri, 19 Mar 2021 00:58:55 +0000
Message-ID: <116809.patch.b2b451e02b5f@nixpkgs.nixlore.dev>
In-Reply-To: <116809@nixpkgs.nixlore.dev>
References: <116809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116809/commits/b2b451e02b5f2a46cbb5012ae035883ac465fc17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puredata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
index 9bc6903e51b8..2a9f78024d46 100644
--- a/pkgs/applications/audio/puredata/default.nix
+++ b/pkgs/applications/audio/puredata/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation  rec {
   pname = "puredata";
-  version = "0.50-2";
+  version = "0.51-4";
 
   src = fetchurl {
     url = "http://msp.ucsd.edu/Software/pd-${version}.src.tar.gz";
-    sha256 = "0dz6r6jy0zfs1xy1xspnrxxks8kddi9c7pxz4vpg2ygwv83ghpg5";
+    sha256 = "sha256-UlkfGDFunyRxyiHD1rQcVjNuBhXsQKCTIy6VzCML/ME=";
   };
 
   nativeBuildInputs = [ autoreconfHook gettext makeWrapper ];
