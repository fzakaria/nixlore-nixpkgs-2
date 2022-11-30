From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-workspace: 5.26.4 -> 5.26.4.1
Date: Wed, 30 Nov 2022 08:09:30 +0000
Message-ID: <203722.patch.d94950082fe0@nixpkgs.nixlore.dev>
In-Reply-To: <203722@nixpkgs.nixlore.dev>
References: <203722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203722/commits/d94950082fe0340d5df48ae8f1355bc0f172d499
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16f1d25e44baa62cb16f74ad9515122d293d25ea)
---
 pkgs/desktops/plasma-5/srcs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index f0b263ae4cf4..ae1dd2433625 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -396,11 +396,11 @@
     };
   };
   plasma-workspace = {
-    version = "5.26.4";
+    version = "5.26.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.26.4/plasma-workspace-5.26.4.tar.xz";
-      sha256 = "06pbghl8gpq63gg9jj29jsizgfq7bcqj9kx48gkqcwvd9gd1q1f9";
-      name = "plasma-workspace-5.26.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.26.4/plasma-workspace-5.26.4.1.tar.xz";
+      sha256 = "7fcca23ff8de6f4aa2261f0180be54422f25047002b7ca6c648e7216459b80fc";
+      name = "plasma-workspace-5.26.4.1.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
