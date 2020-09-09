From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 1.17.21 -> 1.17.26
Date: Wed, 09 Sep 2020 16:35:28 +0000
Message-ID: <97564.patch.2227ca38419d@nixpkgs.nixlore.dev>
In-Reply-To: <97564@nixpkgs.nixlore.dev>
References: <97564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97564/commits/2227ca38419d8c3ed8aa191ec1bfab37b8d9e372
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-202-15129 (#96836)
---
 pkgs/servers/traefik/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
index d7f8cb3a5c63..70860e5afddb 100644
--- a/pkgs/servers/traefik/default.nix
+++ b/pkgs/servers/traefik/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   pname = "traefik";
-  version = "1.7.21";
+  version = "1.7.26";
 
   goPackagePath = "github.com/containous/traefik";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner = "containous";
     repo = "traefik";
     rev = "v${version}";
-    sha256 = "1xfqz73ip5xmrmg6grmczkxq8wq0sr4r2pfya45zb58g3sa15r25";
+    sha256 = "0p09l2jh03hxhygk7n99aw7jj1kpyrd6zfdhyzcmsmd6mxq0ql8f";
   };
 
   buildInputs = [ go-bindata bash ];
