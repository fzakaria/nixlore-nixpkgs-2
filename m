From: =?utf-8?q?=E8=9B=87=E5=B4=A9=E4=B9=83=E9=9F=B3?= <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.8.6 -> 1.8.7
Date: Wed, 09 Jun 2021 21:04:23 +0000
Message-ID: <126401.patch.b12397804660@nixpkgs.nixlore.dev>
In-Reply-To: <126401@nixpkgs.nixlore.dev>
References: <126401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126401/commits/b1239780466045f3a192e1e83c63ed759c7fe319
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index be3b4209eb9e..cc80acd42265 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "1.8.6";
+  version = "1.8.7";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    sha256 = "1h3ry4y62wwcv4z3yjqal4ch4xy40k9s3rq20lqs3r58kblnaxs2";
+    sha256 = "0mw0sizy30slgyd06syd9sqx22dxd08ncqx7srcinj1g7hxylm5z";
   };
 
   nativeBuildInputs = [ makeWrapper ];
