From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maddy: 0.6.2 -> 0.6.3
Date: Tue, 14 Mar 2023 01:22:18 +0000
Message-ID: <221101.patch.61bc76c9f709@nixpkgs.nixlore.dev>
In-Reply-To: <221101@nixpkgs.nixlore.dev>
References: <221101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221101/commits/61bc76c9f709264f35793e0b8e6249add2ea154b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-27582 (CRITICAL).

https://github.com/foxcpp/maddy/releases/tag/v0.6.3
(cherry picked from commit b638c8689b22ae30f49d01e9e55b5a2de684ebfb)
---
 pkgs/servers/maddy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/maddy/default.nix b/pkgs/servers/maddy/default.nix
index 6ea212840971..56679279bcb9 100644
--- a/pkgs/servers/maddy/default.nix
+++ b/pkgs/servers/maddy/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "maddy";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "foxcpp";
     repo = "maddy";
     rev = "v${version}";
-    sha256 = "sha256-DBSqC4EteESYb6RbC2xyS+6YczGviWYnyMz7QvCO3Uc=";
+    sha256 = "sha256-vf+jkXerdwvQhtyiOObBRxh8sYMEcgXC5vNzm5wquBs=";
   };
 
   vendorSha256 = "sha256-10cLNl9jWYX8XIKQkCxJ+/ymZC1YJRHUJWZQhq7zeV4=";
