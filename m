From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fuse: 0-unstable-2026-12-01 -> 0-unstable-2026-12-02
Date: Sun, 13 Dec 2026 06:52:14 +0000
Message-ID: <601718.patch.457d4a838c52@nixpkgs.nixlore.dev>
In-Reply-To: <601718@nixpkgs.nixlore.dev>
References: <601718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601718/commits/457d4a838c52052d994c4aa37f9479d7f715f160
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fuse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fuse.nix b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
index a2823103edd4..442c41219543 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fuse.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fuse";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fuse-libretro";
-    rev = "39559bf211b1e9ede352898957f931f404a74fbc";
-    hash = "sha256-pCgzCVP4bIowvyIq6cVma8+mtBYUKNLZWRs0qpOxKAQ=";
+    rev = "17dc5532aa29448a764a922a1b99f57d5e308dde";
+    hash = "sha256-9MjPwYuAbpiItLe21RUqA+mjOaTC/SmhBNyEBcoLdiY=";
   };
 
   meta = {
