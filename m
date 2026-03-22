From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprprop: 0.1-unstable-2026-02-19 -> 0.1-unstable-2026-12-03
Date: Sun, 22 Mar 2026 00:44:10 +0000
Message-ID: <502077.patch.63c7fd7e1fff@nixpkgs.nixlore.dev>
In-Reply-To: <502077@nixpkgs.nixlore.dev>
References: <502077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502077/commits/63c7fd7e1fff1c3386712503cdab051cd6104091
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprprop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
index 4c3c9f3dbab9..599d08e280ef 100644
--- a/pkgs/by-name/hy/hyprprop/package.nix
+++ b/pkgs/by-name/hy/hyprprop/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hyprprop";
-  version = "0.1-unstable-2026-02-19";
+  version = "0.1-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "918f266dddae39fa4184a1b8bf51ec5381cf29f7";
-    hash = "sha256-aH8h5ZOiyEGtHmEyuE/eFxx8TN7a+NGDnl4V+dbzJ6E=";
+    rev = "5b72d61f3fdfd350cb5719df56f6707d8746155a";
+    hash = "sha256-oVQgqdfKO/zZCqeLk5aGFuzuUvshMebf2V1Am0+wX4c=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hyprprop";
