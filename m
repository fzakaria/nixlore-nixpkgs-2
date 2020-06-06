From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kapow: 0.5.3 -> 0.5.4
Date: Sat, 06 Jun 2020 10:13:02 +0000
Message-ID: <89619.patch.cbcfce30010d@nixpkgs.nixlore.dev>
In-Reply-To: <89619@nixpkgs.nixlore.dev>
References: <89619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89619/commits/cbcfce30010db9b050bbe5b8753fbe7ad29ca52f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kapow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/kapow/default.nix b/pkgs/servers/kapow/default.nix
index 1990dba381da..4f0e8cb4ec7a 100644
--- a/pkgs/servers/kapow/default.nix
+++ b/pkgs/servers/kapow/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "kapow";
-  version = "0.5.3";
+  version = "0.5.4";
 
   goPackagePath = "github.com/BBVA/kapow";
 
@@ -12,7 +12,7 @@ buildGoModule rec {
     owner = "BBVA";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0m5b9lvg5d908d27khyx9p3567pap1b2mxl8fk7cxhb51r89jypj";
+    sha256 = "09qr631vzlgibz6q64f35lqzz9h1g3gxqfbapkrci5i0n3h04yr4";
   };
 
   vendorSha256 = "159s46rhg67mgglaxgddx3k8kssl0cqiq8yjdqgjhhxppf16r7dy";
