From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namespace-cli: 0.0.602 -> 0.0.610
Date: Mon, 14 Dec 2026 00:36:13 +0000
Message-ID: <602136.patch.eea643c15bfb@nixpkgs.nixlore.dev>
In-Reply-To: <602136@nixpkgs.nixlore.dev>
References: <602136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602136/commits/eea643c15bfbca1cfb7c2a3f48e44b165b751a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namespace-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/namespace-cli/package.nix b/pkgs/by-name/na/namespace-cli/package.nix
index 8c903b349a84..139ec9b6ba35 100644
--- a/pkgs/by-name/na/namespace-cli/package.nix
+++ b/pkgs/by-name/na/namespace-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "namespace-cli";
-  version = "0.0.602";
+  version = "0.0.610";
 
   src = fetchFromGitHub {
     owner = "namespacelabs";
     repo = "foundation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HfLdGs6pAsaTuWUEWvsct5j2cKzCiXUdSAcfX5ukNBk=";
+    hash = "sha256-iaRRlYwTw/wA/nz39YAoTcFNEyo4tOQ0ZmBdIMNcLtI=";
   };
 
-  vendorHash = "sha256-5dWuuF8gyjs5DMGqtZriozC4rDgrub4zN4cHVQ8HxkY=";
+  vendorHash = "sha256-ZRiku45y2AAjDX/HYbtILeEhJoT1amBxhepxmbb3Mn0=";
 
   subPackages = [
     "cmd/nsc"
