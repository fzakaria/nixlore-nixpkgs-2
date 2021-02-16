From: "Arthur Gautier" <superbaloo+registrations.github@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OVMF: add help text
Date: Tue, 16 Feb 2021 00:42:23 +0000
Message-ID: <113245.patch.162605324ed2@nixpkgs.nixlore.dev>
In-Reply-To: <113245@nixpkgs.nixlore.dev>
References: <113245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113245/commits/162605324ed2299486b0e6753b634ee8326ef93a
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luke Granger-Brown <github@lukegb.com>
---
 nixos/modules/virtualisation/libvirtd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index f0901982483f..536beb75773c 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -101,6 +101,7 @@ in {
     ovmfPackage = mkOption {
       type = types.package;
       default = pkgs.OVMF;
+      defaultText = "pkgs.OVMF";
       description = ''
         Specifies the default OVMF loader firmware.
       '';
