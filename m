From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_fixup!_yelp-tools:_3.38.0_=E2=86=92_40.0?=
Date: Sun, 21 Mar 2021 19:33:52 +0000
Message-ID: <117138.patch.805a947dfc29@nixpkgs.nixlore.dev>
In-Reply-To: <117138@nixpkgs.nixlore.dev>
References: <117138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117138/commits/805a947dfc29608d5f6c6e545f40d10a778b6cd0
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/yelp-tools/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/misc/yelp-tools/default.nix b/pkgs/development/misc/yelp-tools/default.nix
index f206a8c205ad..6f6cff438b4c 100644
--- a/pkgs/development/misc/yelp-tools/default.nix
+++ b/pkgs/development/misc/yelp-tools/default.nix
@@ -6,6 +6,9 @@
 , itstool
 , gnome3
 , pkg-config
+, meson
+, ninja
+, python3
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +22,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    meson
+    ninja
+    python3
+    python3.pkgs.lxml
   ];
 
   buildInputs = [
