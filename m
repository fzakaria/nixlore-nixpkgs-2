From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxKernel.kernels.linux_lqx: 6.1.2-lqx1 -> 6.1.3-lqx1
Date: Thu, 05 Jan 2023 22:33:06 +0000
Message-ID: <209238.patch.4d0d25a37e05@nixpkgs.nixlore.dev>
In-Reply-To: <209238@nixpkgs.nixlore.dev>
References: <209238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209238/commits/4d0d25a37e056e8d349d8d0ab4a3434faf6a9bb1
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index c061b5433792..a9308ab2eefe 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -11,9 +11,9 @@ let
   };
   # ./update-zen.py lqx
   lqxVariant = {
-    version = "6.1.2"; #lqx
+    version = "6.1.3"; #lqx
     suffix = "lqx1"; #lqx
-    sha256 = "03kwp1c3amk87sjdji9643gr396hca8crqf2z614wkd84vdwary0"; #lqx
+    sha256 = "0vp6skhw4wsxk2nl3m8y975a9bx78h5wl574wsfgnc5nvzmh250l"; #lqx
     isLqx = true;
   };
   zenKernelsFor = { version, suffix, sha256, isLqx }: buildLinux (args // {
