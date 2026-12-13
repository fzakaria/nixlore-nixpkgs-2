From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure-mcp-light: 0.2.2 -> 0.2.3
Date: Sun, 13 Dec 2026 21:18:43 +0000
Message-ID: <602044.patch.00bdfc764358@nixpkgs.nixlore.dev>
In-Reply-To: <602044@nixpkgs.nixlore.dev>
References: <602044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602044/commits/00bdfc76435878a89a94d571c348f5125af0e769
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure-mcp-light/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clojure-mcp-light/package.nix b/pkgs/by-name/cl/clojure-mcp-light/package.nix
index 04df61ffad55..0cbe70e137b5 100644
--- a/pkgs/by-name/cl/clojure-mcp-light/package.nix
+++ b/pkgs/by-name/cl/clojure-mcp-light/package.nix
@@ -10,7 +10,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "clojure-mcp-light";
-  version = "0.2.2";
+  version = "0.2.3";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "bhauman";
     repo = "clojure-mcp-light";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PzYQ6WBlApjGbiAy+FS7QC+Mriqr9Jq6d5cr0LZ2Unk=";
+    hash = "sha256-799QXYhvhFRtKCEKqItY7BwRLQYXgHJT8ZlL4e1DpJI=";
   };
 
   buildInputs = [
