From: =?utf-8?q?Andr=C3=A9_Silva?= <andre.beat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 5.7.10 -> 5.8.1
Date: Sun, 16 Aug 2020 21:18:04 +0000
Message-ID: <95621.patch.0b516d76f4c1@nixpkgs.nixlore.dev>
In-Reply-To: <95621@nixpkgs.nixlore.dev>
References: <95621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95621/commits/0b516d76f4c1f61e761a4c635bd19eb89e879dc0
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-zen.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
index fcc74ecad2a6..c7d14a45068a 100644
--- a/pkgs/os-specific/linux/kernel/linux-zen.nix
+++ b/pkgs/os-specific/linux/kernel/linux-zen.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, buildLinux, ... } @ args:
 
 let
-  version = "5.7.10";
+  version = "5.8.1";
 in
 
 buildLinux (args // {
@@ -12,11 +12,11 @@ buildLinux (args // {
     owner = "zen-kernel";
     repo = "zen-kernel";
     rev = "v${version}-zen1";
-    sha256 = "0m9abjs7xv80zgk5qx7iimxaycif8dlr0g0kzkjyaw9mxji6gp37";
+    sha256 = "122q09d0sybi9lqlaxpq6ffc0ha9127bg3wzjync256lbj5394b7";
   };
 
   extraMeta = {
-    branch = "5.7/master";
+    branch = "5.8/master";
     maintainers = with stdenv.lib.maintainers; [ atemu ];
   };
 
