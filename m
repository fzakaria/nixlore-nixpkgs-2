From: "dhancock@camelot.network" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod: 6.1.3 -> 6.1.7
Date: Mon, 23 Jan 2023 03:37:22 +0000
Message-ID: <212208.patch.dbaa05b5a6d2@nixpkgs.nixlore.dev>
In-Reply-To: <212208@nixpkgs.nixlore.dev>
References: <212208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212208/commits/dbaa05b5a6d2d19694a9c421b4f941cd2adff845
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0a31fabed3d57e807c0b8eb1d443238002cc057)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index fd388b9e4de5..f9b1334d7d95 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,8 +9,8 @@ let
   };
 
   mainVariant = {
-    version = "6.1.3";
-    hash = "sha256-YtkmbbFEfvww7yJ4MpLQ3M6QjbBXSU9Pjwu0Dq/dIcs=";
+    version = "6.1.7";
+    hash = "sha256-cgUxM40cDl4lzoF4St3ckKAtsle2PRehfSag3VaycrY=";
     variant = "main";
   };
 
