From: "Rohit Goswami" <rgoswami@ieee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: Fix 404
Date: Sun, 06 Sep 2020 13:12:04 +0000
Message-ID: <97286.patch.39e64ffb86a9@nixpkgs.nixlore.dev>
In-Reply-To: <97286@nixpkgs.nixlore.dev>
References: <97286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97286/commits/39e64ffb86a9600a061c36d2395b3732badef0cc
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/busybox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 728d2d491187..e68c479b8922 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -32,10 +32,10 @@ let
     CONFIG_FEATURE_WTMP n
   '';
 
-  debianName = "busybox_1.30.1-5";
+  debianName = "busybox_1.30.1-6";
   debianTarball = fetchzip {
     url = "http://deb.debian.org/debian/pool/main/b/busybox/${debianName}.debian.tar.xz";
-    sha256 = "03m4rvs2pd0hj0mdkdm3r4m1gh0bgwr0cvnqds297xnkfi5s01nx";
+    sha256 = "05n6mxc8n4zsli4dijrr2x5c9ggwi223i5za4n0xwhgd4lkhqymw";
   };
   debianDispatcherScript = "${debianTarball}/tree/udhcpc/etc/udhcpc/default.script";
   outDispatchPath = "$out/default.script";
