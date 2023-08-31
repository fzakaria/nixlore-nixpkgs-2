From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloudflared: 2023.8.0 -> 2023.8.1
Date: Thu, 31 Aug 2023 22:12:10 +0000
Message-ID: <252644.patch.ec7fa4e2af38@nixpkgs.nixlore.dev>
In-Reply-To: <252644@nixpkgs.nixlore.dev>
References: <252644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252644/commits/ec7fa4e2af38761d3955aed7cf8d109dc46853c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cloudflared/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index 9163b8a5d59f6..7e88d1a6e95cc 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "cloudflared";
-  version = "2023.8.0";
+  version = "2023.8.1";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cloudflared";
     rev = "refs/tags/${version}";
-    hash = "sha256-2gBVq7qCOJtSPbE1Yiq7J3roAku1ax+vfZ0SZ8WVHz8=";
+    hash = "sha256-EmUcQZSFzICGkI7gv5f3szaAvUugdhUHed9+FkLMrik=";
   };
 
   vendorHash = null;
