From: "LeUlukai" <le.ulukai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texstudio: 3.1.1 -> 3.1.2
Date: Wed, 02 Jun 2021 20:03:14 +0000
Message-ID: <125419.patch.76b536fc4580@nixpkgs.nixlore.dev>
In-Reply-To: <125419@nixpkgs.nixlore.dev>
References: <125419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125419/commits/76b536fc4580fb59f5ca6ac7f75978d0433ca719
X-GitHub-Login: LeUlukai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 12b9c638c4c1..a51056130806 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -3,13 +3,13 @@
 
 mkDerivation rec {
   pname = "texstudio";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "${pname}-org";
     repo = pname;
     rev = version;
-    sha256 = "sha256-MFCQwhdF+WCTqDt4q5qw431y/zqEy9vHudcUYb4BYNQ=";
+    sha256 = "0h5g1sirsy1f2xlq85c1ik1s52gycfipy9yx0flgaw8m4wmhz26v";
   };
 
   nativeBuildInputs = [ qmake wrapQtAppsHook pkg-config ];
