From: "LeUlukai" <le.ulukai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] super-productivity: 7.0.3 -> 7.2.1
Date: Fri, 18 Jun 2021 09:14:50 +0000
Message-ID: <127327.patch.95697c60dd5c@nixpkgs.nixlore.dev>
In-Reply-To: <127327@nixpkgs.nixlore.dev>
References: <127327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127327/commits/95697c60dd5c9a977f86dda8e6610b79a08eefb7
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/super-productivity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index fda81a0357c3..7cb9a9b7e992 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -5,11 +5,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "super-productivity";
-  version = "7.0.3";
+  version = "7.2.1";
 
   src = fetchurl {
     url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-${version}.AppImage";
-    sha256 = "d1f75060afa6acc4e095dd2b62ae554b896b5d041ac483bd4c4525e14cfd9fff";
+    sha256 = "93eeb56fe923c48a9384cde0633e98a9d9dc5c0869fce63b9724ff74bb400049";
     name = "${pname}-${version}.AppImage";
   };
 
