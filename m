From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_latest: 5.14 -> 5.15
Date: Wed, 03 Nov 2021 06:42:30 +0000
Message-ID: <144361.patch.1fcac2a148e8@nixpkgs.nixlore.dev>
In-Reply-To: <144361@nixpkgs.nixlore.dev>
References: <144361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144361/commits/1fcac2a148e81cf6e65855cb1c46ca9c5259d0b9
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6855abbda4db..b90976f707af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20782,7 +20782,7 @@ in
 
   # Update this when adding the newest kernel major version!
   # And update linux_latest_for_hardened below if the patches are already available
-  linuxPackages_latest = linuxPackages_5_14;
+  linuxPackages_latest = linuxPackages_5_15;
   linux_latest = linuxPackages_latest.kernel;
 
   # Realtime kernel packages.
