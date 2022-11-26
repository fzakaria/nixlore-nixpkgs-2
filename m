From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gostatic: 2.34 -> 2.35
Date: Sat, 26 Nov 2022 11:58:42 +0000
Message-ID: <203042.patch.f94c2bbff477@nixpkgs.nixlore.dev>
In-Reply-To: <203042@nixpkgs.nixlore.dev>
References: <203042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203042/commits/f94c2bbff477c51c066e1745697d608792036157
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gostatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gostatic/default.nix b/pkgs/applications/misc/gostatic/default.nix
index 5a90ebf9d814..240df1a91363 100644
--- a/pkgs/applications/misc/gostatic/default.nix
+++ b/pkgs/applications/misc/gostatic/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "gostatic";
-  version = "2.34";
+  version = "2.35";
 
   src = fetchFromGitHub {
     owner = "piranha";
     repo = pname;
     rev = version;
-    hash = "sha256-rdbiIFRZcn9dVaF2anl2iy6FM6boz38vjn+hCpMwcis=";
+    hash = "sha256-pxk9tauB7u0oe6g4maHh+dREZXKwMz44v3KB43yYW6c=";
   };
 
   vendorHash = "sha256-9YCt9crLuYjd+TUXJyx/EAYIMWM5TD+ZyzLeu0RMxVc=";
