From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloat: unstable-2022-03-31 -> unstable-2022-05-10
Date: Wed, 25 May 2022 01:06:40 +0000
Message-ID: <174361.patch.ee880b7fe13d@nixpkgs.nixlore.dev>
In-Reply-To: <174361@nixpkgs.nixlore.dev>
References: <174361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174361/commits/ee880b7fe13d32aede183562e634c4f77deb3ff9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bloat/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/bloat/default.nix b/pkgs/servers/bloat/default.nix
index bea2f705449a..2d0dbde74d52 100644
--- a/pkgs/servers/bloat/default.nix
+++ b/pkgs/servers/bloat/default.nix
@@ -6,12 +6,12 @@
 
 buildGoModule {
   pname = "bloat";
-  version = "unstable-2022-03-31";
+  version = "unstable-2022-05-10";
 
   src = fetchgit {
     url = "git://git.freesoftwareextremist.com/bloat";
-    rev = "a38d29a43592601d37d671db8748f0980071c0c4";
-    sha256 = "sha256-7Hxt0QlOYMBMvDS40fpfSItGkd5nYFQmmjJIevNyeF8=";
+    rev = "1661219ab6e3c12b29d676d57ce452feb81d0dd9";
+    sha256 = "sha256-Vb0WTRYPv0+g0by+h09sDDMVCjRYF28PwbXJNkdX6NA=";
   };
 
   vendorSha256 = null;
