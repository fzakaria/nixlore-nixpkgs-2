From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] libvirt: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:06 +0000
Message-ID: <203342.patch.e1a5cd901551@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/e1a5cd901551e4ee68d749d2cf68bed474b5439f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libvirt/default.nix | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 49cf1907bfd9..6db6b6c3b545 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -38,23 +38,23 @@
 , nixosTests
 
   # Linux
-, acl ? null
-, attr ? null
-, audit ? null
-, dmidecode ? null
-, fuse ? null
-, kmod ? null
-, libapparmor ? null
-, libcap_ng ? null
-, libnl ? null
-, libpciaccess ? null
-, libtirpc ? null
-, lvm2 ? null
-, numactl ? null
-, numad ? null
-, parted ? null
-, systemd ? null
-, util-linux ? null
+, acl
+, attr
+, audit
+, dmidecode
+, fuse
+, kmod
+, libapparmor
+, libcap_ng
+, libnl
+, libpciaccess
+, libtirpc
+, lvm2
+, numactl
+, numad
+, parted
+, systemd
+, util-linux
 
   # Darwin
 , gmp
