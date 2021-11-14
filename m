From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] etcd_3_4: remove deleteVendor
Date: Sun, 14 Nov 2021 22:41:59 +0000
Message-ID: <146040.patch.6ddfb95faf63@nixpkgs.nixlore.dev>
In-Reply-To: <146040@nixpkgs.nixlore.dev>
References: <146040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146040/commits/6ddfb95faf63e468d39f0f917bd98c0836bc27d3
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no op with `vendorSha256 = null`, should have been removed in f89abb76bc16a6c7ade6ecc52b7acde28382eef1
---
 pkgs/servers/etcd/3.4.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/etcd/3.4.nix b/pkgs/servers/etcd/3.4.nix
index 1c1aa49267f6..dc2e5adb961a 100644
--- a/pkgs/servers/etcd/3.4.nix
+++ b/pkgs/servers/etcd/3.4.nix
@@ -4,7 +4,6 @@ buildGoModule rec {
   pname = "etcd";
   version = "3.4.18";
 
-  deleteVendor = true;
   vendorSha256 = null;
 
   doCheck = false;
