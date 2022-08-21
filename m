From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] varnish71: 7.1.1 -> 7.1.2
Date: Sun, 21 Aug 2022 00:29:26 +0000
Message-ID: <187665.patch.fbced147ed77@nixpkgs.nixlore.dev>
In-Reply-To: <187665@nixpkgs.nixlore.dev>
References: <187665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187665/commits/fbced147ed77c5406e716ace451e825bfd6b9db4
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/varnishcache/varnish-cache/blob/7.1/doc/changes.rst#varnish-cache-712-2022-11-08
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index bcea66bb39f7..c7cc46c7146b 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -53,7 +53,7 @@ in
     hash = "sha256-UVkA2+tH/9MOs5BlyuAzFnmD7Pm9A6lDWic2B+HRKNs=";
   };
   varnish71 = common {
-    version = "7.1.1";
-    hash = "sha256-LK++JZDn1Yp7rIrZm+kuRA/k04raaBbdiDbyL6UToZA=";
+    version = "7.1.2";
+    hash = "sha256-h+nezLrDgUSn1ad8o5vh8zBfg9n20qiNjYlRhxJ3k2c=";
   };
 }
