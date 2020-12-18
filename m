From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] linuxPackages_latest: update to linuxPackages_5_9
Date: Fri, 18 Dec 2020 22:29:45 +0000
Message-ID: <107176.patch.efaf45501cc2@nixpkgs.nixlore.dev>
In-Reply-To: <107176@nixpkgs.nixlore.dev>
References: <107176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107176/commits/efaf45501cc28f17f25226ab003eb21fe9b357af
X-GitHub-Login: vq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux 5.9 package set was introduced in
0a614d2fb559115a63cd8ad66ed916f9d6c14ec7 but the linuxPackages_latest
packageset alias wasn't updated.

(cherry picked from commit 873497f94f7726de67f2159b3861cce6fb477868)

Linux 5.8.x is EOL.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cfb4ee0c2af..a3860c9f0ac1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17929,7 +17929,7 @@ in
 
   # Update this when adding the newest kernel major version!
   # And update linux_latest_for_hardened below if the patches are already available
-  linuxPackages_latest = linuxPackages_5_8;
+  linuxPackages_latest = linuxPackages_5_9;
   linux_latest = linuxPackages_latest.kernel;
 
   # Realtime kernel packages.
