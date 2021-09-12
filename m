From: "Derek Kulinski" <derek.kulinski@teradata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-swag: 1.6.7 -> 1.7.1
Date: Sun, 12 Sep 2021 23:29:26 +0000
Message-ID: <137590.patch.94f6761b9698@nixpkgs.nixlore.dev>
In-Reply-To: <137590@nixpkgs.nixlore.dev>
References: <137590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137590/commits/94f6761b969835b303e89617f033137e7d6e8441
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-swag/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/go-swag/default.nix b/pkgs/development/tools/go-swag/default.nix
index 0a0eb41d6131..5211a2e3293b 100644
--- a/pkgs/development/tools/go-swag/default.nix
+++ b/pkgs/development/tools/go-swag/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "go-swag";
-  version = "1.6.7";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "swaggo";
     repo = "swag";
-    rev = "df209afeed2334a97c83aff34ea7abcad85c31f6";
-    sha256 = "17pmcfkcmgjvs4drs0fyhp2m39gw83s0ck3rdzdkgdhrbhva9ksx";
+    rev = "v${version}";
+    sha256 = "1hcpq85rdip2q75zxqdx2nbn9v1m89vliyc7gbir4f8nw4dzvcwm";
   };
 
-  vendorSha256 = "1i2n2sz2hc89nf2fqfq3swldz0xwrnms4j9q0lrss5gm3bk49q7f";
+  vendorSha256 = "0n6f4z2jvmpg7pr3pyq64a4rh150ixn8dwkzk17j0vcy4bh9fka3";
 
   subPackages = [ "cmd/swag" ];
 
