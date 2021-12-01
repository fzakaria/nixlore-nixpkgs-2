From: "LeUlukai" <le.ulukai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] super-productivity: 7.8.0 -> 7.9.1
Date: Wed, 01 Dec 2021 15:13:20 +0000
Message-ID: <148162.patch.d703fdc619ed@nixpkgs.nixlore.dev>
In-Reply-To: <148162@nixpkgs.nixlore.dev>
References: <148162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148162/commits/d703fdc619ed75b3ef0636d6f62bfe8a47d3b7dd
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/super-productivity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index 86d1cee4e72e..73a6b7b457ec 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "super-productivity";
-  version = "7.8.0";
+  version = "7.9.1";
 
   src = fetchurl {
     url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-${version}.AppImage";
-    sha256 = "dbc92022efc3a0ac565259b57034412bb3fc4b86c084d98b8b96369c916e9f7a";
+    sha256 = "sha256:0lxnl5ai23dwfsyrkpi9l1a0gl0qn6vp7hzmca77nyx974d6j8m4";
     name = "${pname}-${version}.AppImage";
   };
 
