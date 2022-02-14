From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libindicator/default.nix
Date: Mon, 14 Feb 2022 17:11:04 +0000
Message-ID: <160010.patch.862bfa80641c@nixpkgs.nixlore.dev>
In-Reply-To: <160010@nixpkgs.nixlore.dev>
References: <160010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160010/commits/862bfa80641cd19b68c1ef9daf37dafbc1c029b3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libindicator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libindicator/default.nix b/pkgs/development/libraries/libindicator/default.nix
index b61a3057413d..d06657b0081d 100644
--- a/pkgs/development/libraries/libindicator/default.nix
+++ b/pkgs/development/libraries/libindicator/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "12.10.1";
 
   src = fetchurl {
-    url = "${meta.homepage}/${lib.versions.majorMinor version}/${version}/+download/libindicator-${version}.tar.gz";
+    url = "https://launchpad.net/libindicator/${lib.versions.majorMinor version}/${version}/+download/libindicator-${version}.tar.gz";
     sha256 = "b2d2e44c10313d5c9cd60db455d520f80b36dc39562df079a3f29495e8f9447f";
   };
 
