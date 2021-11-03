From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/kernel: test 5.15 kernel
Date: Wed, 03 Nov 2021 06:42:32 +0000
Message-ID: <144361.patch.2a4bc078c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <144361@nixpkgs.nixlore.dev>
References: <144361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144361/commits/2a4bc078c4e00bd117f1bf24a4fe7679f06e43f1
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kernel-generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index 8ae7ebf0a7bb..0f969c6a74b0 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -32,6 +32,7 @@ with pkgs; {
   linux_5_4 = makeKernelTest "5.4" linuxPackages_5_4;
   linux_5_10 = makeKernelTest "5.10" linuxPackages_5_10;
   linux_5_14 = makeKernelTest "5.14" linuxPackages_5_14;
+  linux_5_15 = makeKernelTest "5.15" linuxPackages_5_15;
 
   linux_testing = makeKernelTest "testing" linuxPackages_testing;
 }
