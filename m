From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages_testing_bcachefs: add raitobezarius as maintainer
Date: Fri, 14 Jul 2023 17:03:06 +0000
Message-ID: <243516.patch.9895d0b0c50d@nixpkgs.nixlore.dev>
In-Reply-To: <243516@nixpkgs.nixlore.dev>
References: <243516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243516/commits/9895d0b0c50d0db40454bc4d035cbfc2597568b8
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am daily driving bcachefs now.
---
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index b2cbe3b48881..0763ffda26b9 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -20,7 +20,7 @@
   extraMeta = {
     branch = "master";
     broken = stdenv.isAarch64;
-    maintainers = with lib.maintainers; [ davidak Madouura pedrohlc ];
+    maintainers = with lib.maintainers; [ davidak Madouura pedrohlc raitobezarius ];
   };
 
   structuredExtraConfig = with lib.kernel; {
