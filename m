From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: 6.21.0 -> 6.23.0, signal-desktop-beta: 6.22.0-beta.3
Date: Mon, 03 Jul 2023 21:41:10 +0000
Message-ID: <241353.patch.08e146a278d8@nixpkgs.nixlore.dev>
In-Reply-To: <241353@nixpkgs.nixlore.dev>
References: <241353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241353/commits/08e146a278d8012ff5f6be1ba74070acdc72b7f7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-> 6.24.0-beta.1

https://github.com/signalapp/Signal-Desktop/releases/tag/v6.22.0
https://github.com/signalapp/Signal-Desktop/releases/tag/v6.23.0

https://github.com/signalapp/Signal-Desktop/releases/tag/v6.24.0-beta.1
(cherry picked from commit 9e641e3fcb1f6e033e5f9d3147d662c9fce9f6fa)
---
 .../instant-messengers/signal-desktop/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index bccb2b504c7c..b150c2f9fbbf 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -1,12 +1,12 @@
 { callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   signal-desktop = {
     dir = "Signal";
-    version = "6.21.0";
-    hash = "sha256-MDjh2slEmGCMn0Q4YsIzVQO2I7ZE5XUJX5qH4OYFFxw=";
+    version = "6.23.0";
+    hash = "sha256-WZe1fJ6H+h7QcXn+gR7OJ+KSOgd9NxTDLMs7UOFeq70=";
   };
   signal-desktop-beta = {
     dir = "Signal Beta";
-    version = "6.22.0-beta.3";
-    hash = "sha256-Obc7JHfsFrkJkcgm/i9/6hDsoHczqz7txg4W+u/Jems=";
+    version = "6.24.0-beta.1";
+    hash = "sha256-tA1xsgtAeOn0c0HcZutj+Pqrsr0JV5bQOnknH4t/QkY=";
   };
 }
