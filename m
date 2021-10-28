From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nodejs-16_x: 16.8.0 -> 16.9.0
Date: Thu, 28 Oct 2021 13:37:30 +0000
Message-ID: <143381.patch.404f0f62c50c@nixpkgs.nixlore.dev>
In-Reply-To: <143381@nixpkgs.nixlore.dev>
References: <143381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143381/commits/404f0f62c50c3ac0ac403dc42aaf08c47ebcfdc0
X-GitHub-Login: ZJvandeWeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nodejs/node/releases/tag/v16.9.0
(cherry picked from commit f60eca11eff3966f2b39a1c6e8acd1a17cd48da7)
---
 pkgs/development/web/nodejs/v16.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index 805e62be8d62..c2f1f02ee378 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -8,7 +8,7 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "16.8.0";
-    sha256 = "14k3njj382im3q4k6dhsxdk07gs81hw2k0nrixfvlw1964k04ydq";
+    version = "16.9.0";
+    sha256 = "0vv6igmnz4fkr4i8gczxxw2qgcvydkpy71w3lskah8zw1lh69rqs";
     patches = [ ./disable-darwin-v8-system-instrumentation.patch ];
   }
