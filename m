From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dpdk: wrap python scripts
Date: Wed, 26 Jan 2022 00:35:13 +0000
Message-ID: <156790.patch.5ab992b43add@nixpkgs.nixlore.dev>
In-Reply-To: <156790@nixpkgs.nixlore.dev>
References: <156790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156790/commits/5ab992b43add5fd936804ce863cf7d3c2aa53914
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 7592be483f53..1ec3d552fb36 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -37,6 +37,7 @@ in stdenv.mkDerivation rec {
     numactl
     openssl.dev
     zlib
+    python3
   ] ++ lib.optionals mod kernel.moduleBuildDependencies;
 
   # Propagated to support current DPDK users in nixpkgs which statically link
