From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] nettools: Add mii-tool
Date: Sat, 24 Jul 2021 13:43:58 +0000
Message-ID: <131345.patch.370a25c0eeec@nixpkgs.nixlore.dev>
In-Reply-To: <131345@nixpkgs.nixlore.dev>
References: <131345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131345/commits/370a25c0eeec6451db0a1fa424308e661b340fea
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/net-tools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index c9410c27df96..9630b5c0c7a1 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     "HAVE_SERIAL_TOOLS=1"
     "HAVE_HOSTNAME_TOOLS=1"
     "HAVE_HOSTNAME_SYMLINKS=1"
+    "HAVE_MII=1"
   ];
 
   meta = {
