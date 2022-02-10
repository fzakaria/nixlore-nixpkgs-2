From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "Revert "linuxPackages: bump default 5.10 -> 5.15""
Date: Thu, 10 Feb 2022 08:06:35 +0000
Message-ID: <158919.patch.a4a2ca5a7390@nixpkgs.nixlore.dev>
In-Reply-To: <158919@nixpkgs.nixlore.dev>
References: <158919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158919/commits/a4a2ca5a73901e8bc0779b2bcbec02050ec8888d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7546480323cbab1aae70e1447fc127bb1861740c.
---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d9a96164c6aa..ec7fb699f78a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -530,7 +530,7 @@ in {
   });
 
   packageAliases = {
-    linux_default = packages.linux_5_10;
+    linux_default = packages.linux_5_15;
     # Update this when adding the newest kernel major version!
     linux_latest = packages.linux_5_16;
     linux_mptcp = packages.linux_mptcp_95;
