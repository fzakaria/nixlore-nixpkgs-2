From: "Sheng Wang" <sheng@a64.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] golden-cheetah: qt5.14 -> qt5
Date: Sun, 24 Apr 2022 04:15:52 +0000
Message-ID: <170050.patch.ad6396d3181e@nixpkgs.nixlore.dev>
In-Reply-To: <170050@nixpkgs.nixlore.dev>
References: <170050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170050/commits/ad6396d3181eb10b4c421130a5d18f20bb00255d
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16ee7ddc6fef..0014cb663188 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34858,7 +34858,7 @@ with pkgs;
     inherit pkgs lib stdenv;
   };
 
-  golden-cheetah = libsForQt514.callPackage ../applications/misc/golden-cheetah {};
+  golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
 
   linkchecker = callPackage ../tools/networking/linkchecker { };
 
