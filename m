From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waydroid: cleanup inputs
Date: Tue, 03 Jan 2023 16:45:17 +0000
Message-ID: <208899.patch.99b715f39d0d@nixpkgs.nixlore.dev>
In-Reply-To: <208899@nixpkgs.nixlore.dev>
References: <208899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208899/commits/99b715f39d0dbf003fd5e8f04209dfcd6f88ae34
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/waydroid/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/waydroid/default.nix b/pkgs/os-specific/linux/waydroid/default.nix
index 3ed99073d1cd..efa21cfb26b5 100644
--- a/pkgs/os-specific/linux/waydroid/default.nix
+++ b/pkgs/os-specific/linux/waydroid/default.nix
@@ -1,15 +1,12 @@
-{ stdenv
-, lib
+{ lib
 , fetchFromGitHub
 , python3Packages
-, bash
 , dnsmasq
 , gawk
 , getent
 , kmod
 , lxc
 , iproute2
-, iptables
 , nftables
 , util-linux
 , which
