From: "Todor Genov" <tgenov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump tailscale up to 1.38.3
Date: Thu, 30 Mar 2023 20:31:02 +0000
Message-ID: <223957.patch.94598d1314a6@nixpkgs.nixlore.dev>
In-Reply-To: <223957@nixpkgs.nixlore.dev>
References: <223957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223957/commits/94598d1314a650800894b392c78da52eb5997b53
X-GitHub-Login: tgenov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 998115f894c3..959ecb2f2a72 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "1.38.2";
+  version = "1.38.3";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-5WNP1wVaKKTauny/dANODMCiQmyzOcWRd83RUInoCuk=";
+    sha256 = "0jkkg0gn579vnncszpna8l388jbgbcv1lgkk6f0v2kf6l5wyg8jh";
   };
   vendorHash = "sha256-LIvaxSo+4LuHUk8DIZ27IaRQwaDnjW6Jwm5AEc/V95A=";
 
