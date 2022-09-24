From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdoc: 0.10.0 -> 0.11.0
Date: Sat, 24 Sep 2022 16:59:34 +0000
Message-ID: <192792.patch.472f68a817a8@nixpkgs.nixlore.dev>
In-Reply-To: <192792@nixpkgs.nixlore.dev>
References: <192792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192792/commits/472f68a817a89266d22ffd5ca18b84c3a25bd726
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mmdoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
index bc92bb2d45f7..b3a2d6fc27c7 100644
--- a/pkgs/tools/text/mmdoc/default.nix
+++ b/pkgs/tools/text/mmdoc/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mmdoc";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "ryantm";
     repo = "mmdoc";
     rev = version;
-    hash = "sha256-c2YwlvJQfVRjldzfOjTSztIUg64GWq+5ijkFxp4qA8I=";
+    hash = "sha256-CcegvyP4OSdpaJcugEnQlXXPk3KHcz/RBibxiBJabOY=";
   };
 
   nativeBuildInputs = [ ninja meson pkg-config xxd ];
