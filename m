From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odhcp6c: 0-unstable-2026-06-27 -> 0-unstable-2026-12-11
Date: Sun, 13 Dec 2026 07:12:14 +0000
Message-ID: <601722.patch.79d4390fd78f@nixpkgs.nixlore.dev>
In-Reply-To: <601722@nixpkgs.nixlore.dev>
References: <601722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601722/commits/79d4390fd78f899f031a739645d6aae934ccc161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odhcp6c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odhcp6c/package.nix b/pkgs/by-name/od/odhcp6c/package.nix
index a149d7597435..ba059906be20 100644
--- a/pkgs/by-name/od/odhcp6c/package.nix
+++ b/pkgs/by-name/od/odhcp6c/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odhcp6c";
-  version = "0-unstable-2026-06-27";
+  version = "0-unstable-2026-12-11";
   __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/odhcp6c.git";
-    rev = "10a52220aec9d45803518d8cc4d63e552484ed61";
-    hash = "sha256-IDBbVWs017JcrApJ3s8fjEQghWCwrK1d+E6Wp5eHNX4=";
+    rev = "3f071959ee2f03c5182ff84f35ae4f9a9843d74d";
+    hash = "sha256-9P2jhJgQxVR3RM4AlsL1SJJU8zgcJGNLmluXOWhpYew=";
   };
 
   # fix build w/ glibc-2.44
