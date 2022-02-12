From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mudlet: 4.12.0 -> 4.15.0
Date: Sat, 12 Feb 2022 16:59:06 +0000
Message-ID: <159587.patch.85cf7794779c@nixpkgs.nixlore.dev>
In-Reply-To: <159587@nixpkgs.nixlore.dev>
References: <159587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159587/commits/85cf7794779c2cb860ae8d7ccf49a5e0df859b2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index aacc15d19b97..bc905a3d3373 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -8,14 +8,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mudlet";
-  version = "4.12.0";
+  version = "4.15.0";
 
   src = fetchFromGitHub {
     owner = "Mudlet";
     repo = "Mudlet";
     rev = "Mudlet-${version}";
     fetchSubmodules = true;
-    sha256 = "023plm5mwm15xikmdh1mq3gx1n7y4a0r0kw9fvk3rvm9brm78hzp";
+    sha256 = "sha256-JaPE11MmBzmhadPE4Kp2TK5RJJVe/nkXD/Jhy/M0tOY=";
   };
 
   nativeBuildInputs = [ pkg-config cmake wrapQtAppsHook git qttools which ];
