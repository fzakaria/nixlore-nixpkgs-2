From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/xvfb-run/default.nix
Date: Tue, 13 Jul 2021 08:56:37 +0000
Message-ID: <130081.patch.bda2396b3654@nixpkgs.nixlore.dev>
In-Reply-To: <130081@nixpkgs.nixlore.dev>
References: <130081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130081/commits/bda2396b36545b3fb54831338388f5f25111d591
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/tools/misc/xvfb-run/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
index bbf2dfe4ac8f..1e2f7732a016 100644
--- a/pkgs/tools/misc/xvfb-run/default.nix
+++ b/pkgs/tools/misc/xvfb-run/default.nix
@@ -3,7 +3,7 @@
 let
   xvfb-run = fetchurl {
     name = "xvfb-run";
-    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/d91437898649f9342c6582cc6f5e9eecef67b7e6/xorg-server/trunk/xvfb-run";
+    url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/a587e23ea036ab5be65f32b1fd0e641c50a7eb90/xorg-server/trunk/xvfb-run";
     sha256 = "1307mz4nr8ga3qz73i8hbcdphky75rq8lrvfk2zm4kmv6pkbk611";
   };
 in
