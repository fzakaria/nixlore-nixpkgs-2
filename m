From: "witcher" <witcher@wiredspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] signal-desktop: v6.10.1 -> v6.14.0
Date: Mon, 17 Apr 2023 11:14:56 +0000
Message-ID: <226622.patch.d03d4be2b0a3@nixpkgs.nixlore.dev>
In-Reply-To: <226622@nixpkgs.nixlore.dev>
References: <226622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226622/commits/d03d4be2b0a3b1d1959be52082140f2aad3e4749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 711041757168b239548041e4ecab29f392cec5bd)
---
 .../networking/instant-messengers/signal-desktop/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index be06dbf386ba..aa8d29b5c664 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -1,8 +1,8 @@
 { callPackage }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   signal-desktop = {
     dir = "Signal";
-    version = "6.10.1";
-    hash = "sha256-uWwRgP9iYirZU9x3QtS5lRGI7vLOOtX4B4fgVuYxkho=";
+    version = "6.14.0";
+    hash = "sha256-dy/qzOv3x+nv3tIwHJUQ2BIwUNsvGbsKZOZxkgD3270=";
   };
   signal-desktop-beta = {
     dir = "Signal Beta";
