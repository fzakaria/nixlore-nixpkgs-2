From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress6_1: 6.1.1 -> 6.1.2
Date: Sat, 20 May 2023 13:34:39 +0000
Message-ID: <233020.patch.3418dd747f51@nixpkgs.nixlore.dev>
In-Reply-To: <233020@nixpkgs.nixlore.dev>
References: <233020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233020/commits/3418dd747f51f61a9b5fb48a7b7da634d7f134b6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade appears to contain 3 security fixes.

https://wordpress.org/documentation/wordpress-version/version-6-1-2/
(cherry picked from commit 149fa3e66dc4e542cf21e02b4328cd78d4bb31c8)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 3beef235f669..316e70e24152 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -5,8 +5,8 @@
     hash = "sha256-eSi0qwzXoJ1wYUzi34s7QbBbwRm2hfXoyGFivhPBq5o=";
   };
   wordpress6_1 = {
-    version = "6.1.1";
-    hash = "sha256-IR6FSmm3Pd8cCHNQTH1oIaLYsEP1obVjr0bDJkD7H60=";
+    version = "6.1.2";
+    hash = "sha256-ozpuCVeni71CUylmUBk8wVo5ygZAKY7IdZ12DKbpSrw=";
   };
   wordpress6_2 = {
     version = "6.2.1";
