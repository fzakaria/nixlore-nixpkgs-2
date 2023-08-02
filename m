From: "techknowlogick" <techknowlogick@gitea.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.6.4 -> 2.7.2
Date: Wed, 02 Aug 2023 21:48:01 +0000
Message-ID: <246859.patch.0ec02c49f693@nixpkgs.nixlore.dev>
In-Reply-To: <246859@nixpkgs.nixlore.dev>
References: <246859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246859/commits/0ec02c49f693d28cc57d90733a628de2cbeeeca2
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/caddyserver/caddy/compare/v2.6.4...v2.7.0
---
 pkgs/servers/caddy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index 4bd159f2c7e4..e4e653e0d0b1 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -7,7 +7,7 @@
 , installShellFiles
 }:
 let
-  version = "2.6.4";
+  version = "2.7.2";
   dist = fetchFromGitHub {
     owner = "caddyserver";
     repo = "dist";
@@ -23,10 +23,10 @@ buildGoModule {
     owner = "caddyserver";
     repo = "caddy";
     rev = "v${version}";
-    hash = "sha256-3a3+nFHmGONvL/TyQRqgJtrSDIn0zdGy9YwhZP17mU0=";
+    hash = "sha256-3a756+3HNEassOCQ6HFDi9GQJIo5sD9F3zkdzDUn3Uo=";
   };
 
-  vendorHash = "sha256-toi6efYZobjDV3YPT9seE/WZAzNaxgb1ioVG4txcuXM=";
+  vendorHash = "sha256-lLPI5OkTNJn697cvVR/O+FpHOBCn7e6Ef/BP0jlVY3E=";
 
   subPackages = [ "cmd/caddy" ];
 
