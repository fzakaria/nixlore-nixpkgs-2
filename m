From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod: 6.1.13 -> 6.1.14
Date: Fri, 03 Mar 2023 20:37:43 +0000
Message-ID: <219401.patch.a92dde23316d@nixpkgs.nixlore.dev>
In-Reply-To: <219401@nixpkgs.nixlore.dev>
References: <219401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219401/commits/a92dde23316d80e1b688ca52591ad67a6bcaff45
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.2.1 is out but it's quite new and 6.1.14 is still a supported release. Stay on
6.1 for now.
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index cebb77e3180e..2c981fbfe096 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,8 +9,8 @@ let
   };
 
   mainVariant = {
-    version = "6.1.13";
-    hash = "sha256-H3bEKPzwqpeDWlsj3ciP5D8NXVBvi+oKisWXveHnjLQ=";
+    version = "6.1.14";
+    hash = "sha256-jhCA2AFlydC7OafO2xlBnZJYjGF62fxtgvj60xQ3Pbs=";
     variant = "main";
   };
 
