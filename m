From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] docker-proxy: remove invalid `godeps = null`
Date: Thu, 26 Aug 2021 12:21:39 +0000
Message-ID: <135785.patch.28a9db9d9209@nixpkgs.nixlore.dev>
In-Reply-To: <135785@nixpkgs.nixlore.dev>
References: <135785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135785/commits/28a9db9d9209a68cafb6ac102a3f23032c49dd88
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/proxy.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/proxy.nix b/pkgs/applications/virtualization/docker/proxy.nix
index 59fc80eefbf7..a247e2cecfaf 100644
--- a/pkgs/applications/virtualization/docker/proxy.nix
+++ b/pkgs/applications/virtualization/docker/proxy.nix
@@ -13,8 +13,6 @@ buildGoPackage rec {
 
   goPackagePath = "github.com/docker/libnetwork";
 
-  goDeps = null;
-
   installPhase = ''
     install -m755 -D ./go/bin/proxy $out/bin/docker-proxy
   '';
