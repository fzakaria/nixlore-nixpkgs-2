From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest: 5.12.12 -> 5.13
Date: Wed, 21 Jul 2021 20:06:47 +0000
Message-ID: <130976.patch.c11ea1aa1e92@nixpkgs.nixlore.dev>
In-Reply-To: <130976@nixpkgs.nixlore.dev>
References: <130976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130976/commits/c11ea1aa1e9246d4935d5e476a2a1d81728625ad
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 367a53a82b0 ("linux_5_13: init at 5.13")
(cherry picked from commit 0c21d0fd7035d65e48d561a64d1ad1454c640aff)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a46a640a85e..d12c932cf833 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20716,7 +20716,7 @@ in
 
   # Update this when adding the newest kernel major version!
   # And update linux_latest_for_hardened below if the patches are already available
-  linuxPackages_latest = linuxPackages_5_12;
+  linuxPackages_latest = linuxPackages_5_13;
   linux_latest = linuxPackages_latest.kernel;
 
   # Realtime kernel packages.
