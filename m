From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestream: 0.5.19 -> 0.5.20
Date: Sun, 13 Dec 2026 12:16:08 +0000
Message-ID: <601822.patch.177eeb03e851@nixpkgs.nixlore.dev>
In-Reply-To: <601822@nixpkgs.nixlore.dev>
References: <601822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601822/commits/177eeb03e851a57dcc6fc64f60cae71cb9b99339
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index 5b5feded79a6..1c3097a89e64 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "litestream";
-  version = "0.5.19";
+  version = "0.5.20";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EGVeRauq6LmV35LxIvmNP6aAtaWjAOWq4ny9kKxvhUY=";
+    hash = "sha256-9az7NhG9bz9rHvkUTRLgPNmrp6bLMiNYNRN0Dbs2pUo=";
   };
 
   ldflags = [
