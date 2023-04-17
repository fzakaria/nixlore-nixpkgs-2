From: "witcher" <witcher@wiredspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] signal-desktop: v6.10.1 -> v6.14.0
Date: Mon, 17 Apr 2023 10:46:02 +0000
Message-ID: <226620.patch.711041757168@nixpkgs.nixlore.dev>
In-Reply-To: <226620@nixpkgs.nixlore.dev>
References: <226620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226620/commits/711041757168b239548041e4ecab29f392cec5bd
X-GitHub-Login: Witcher01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
