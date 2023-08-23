From: "Jerry" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxKernel.kernels.linux_zen: 6.4.7-zen1 -> 6.4.11-zen2
Date: Wed, 23 Aug 2023 20:22:33 +0000
Message-ID: <251034.patch.f9afb74a83f1@nixpkgs.nixlore.dev>
In-Reply-To: <251034@nixpkgs.nixlore.dev>
References: <251034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251034/commits/f9afb74a83f12eae19a2ebdd11e95c531ec6d423
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 7c32a5dae5c45..43ff1d5e17912 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -4,9 +4,9 @@ let
   # comments with variant added for update script
   # ./update-zen.py zen
   zenVariant = {
-    version = "6.4.7"; #zen
-    suffix = "zen1"; #zen
-    sha256 = "1xxznqkgn17sh134c4szjhk8im342zh7z6200k3csnqd9fink2r7"; #zen
+    version = "6.4.11"; #zen
+    suffix = "zen2"; #zen
+    sha256 = "18ywpibdpvlqdmakgwkvlb1xdq99g0c3i8g78h6cfrvzzfi4r995"; #zen
     isLqx = false;
   };
   # ./update-zen.py lqx
