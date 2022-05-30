From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] grub2_xen: mark broken
Date: Mon, 30 May 2022 20:41:43 +0000
Message-ID: <175520.patch.4c29196c973d@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/4c29196c973d7d341c4bf428d91fce529720be69
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/2.0x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
index f45116ddf227..442cf4f0c836 100644
--- a/pkgs/tools/misc/grub/2.0x.nix
+++ b/pkgs/tools/misc/grub/2.0x.nix
@@ -164,6 +164,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    broken = xenSupport;
     description = "GNU GRUB, the Grand Unified Boot Loader (2.x beta)";
 
     longDescription =
