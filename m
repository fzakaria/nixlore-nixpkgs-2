From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pietrasanta-traceroute: 0.0.5-unstable-2024-09-06 -> 0.1.36-unstable-2026-12-02
Date: Fri, 04 Sep 2026 13:02:48 +0000
Message-ID: <559881.patch.0a5ed0668d04@nixpkgs.nixlore.dev>
In-Reply-To: <559881@nixpkgs.nixlore.dev>
References: <559881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559881/commits/0a5ed0668d0462ff4e44bea1ea35a60bdc352c47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pietrasanta-traceroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pietrasanta-traceroute/package.nix b/pkgs/by-name/pi/pietrasanta-traceroute/package.nix
index 512e6e80cf0e..87078eb747ba 100644
--- a/pkgs/by-name/pi/pietrasanta-traceroute/package.nix
+++ b/pkgs/by-name/pi/pietrasanta-traceroute/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pietrasanta-traceroute";
-  version = "0.0.5-unstable-2024-09-06";
+  version = "0.1.36-unstable-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "catchpoint";
     repo = "Pietrasanta-traceroute";
-    rev = "e4a5cf94dccd646e03b9b75a762e9b014e3a3128";
-    hash = "sha256-5FbuITewgSh6UFUU1vttkokk8uZ2IrzkDwsCuWJPKlM=";
+    rev = "49654b1a4ce9e70ecfb06a623fe066a56840898e";
+    hash = "sha256-Dharw7dVmIFAw1PdoV1gG8smChpeiIzo7iACeEZ5t6A=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
