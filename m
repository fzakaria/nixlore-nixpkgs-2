From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-ai: 0.11.5 -> 0.11.6
Date: Sun, 13 Dec 2026 06:08:35 +0000
Message-ID: <601709.patch.39c8f46ace28@nixpkgs.nixlore.dev>
In-Reply-To: <601709@nixpkgs.nixlore.dev>
References: <601709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601709/commits/39c8f46ace285ade546d45b36576f2991c686510
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-ai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-ai/package.nix b/pkgs/by-name/zs/zsh-ai/package.nix
index c3f7bb446080..9ffa1267fb4d 100644
--- a/pkgs/by-name/zs/zsh-ai/package.nix
+++ b/pkgs/by-name/zs/zsh-ai/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "zsh-ai";
-  version = "0.11.5";
+  version = "0.11.6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "matheusml";
     repo = "zsh-ai";
     rev = "v${version}";
-    sha256 = "sha256-oEEY/sec0uAmaqx1Y5lD/6NHOuJveB62sarIc8I1yys=";
+    sha256 = "sha256-Zfb0JASxoebHAiEy1G+DzxiZh3QlNvqnNe0ewwf0vzA=";
   };
 
   installPhase = ''
