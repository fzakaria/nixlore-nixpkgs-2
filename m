From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] Fix whitespace error
Date: Fri, 30 Jul 2021 15:25:55 +0000
Message-ID: <132082.patch.d03afc6b185b@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/d03afc6b185bd627b4b321ccff2b57d968dc4993
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nordvpn/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index b567f6979d64..38c8a01a9099 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -17,9 +17,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/
-
     sed -i 's;ExecStart=.*;;g' unpacked/usr/lib/systemd/system/nordvpnd.service
-    
     cp -r unpacked/* $out/
     mv $out/usr/* $out/
     cp $out/sbin/* $out/bin/
