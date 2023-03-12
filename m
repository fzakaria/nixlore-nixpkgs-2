From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_supercolliderPlugins.sc3-plugins:_3.11.1_=E2=86=92_?= =?utf-8?q?3.13.0?=
Date: Sun, 12 Mar 2023 02:55:07 +0000
Message-ID: <220766.patch.72094bce6397@nixpkgs.nixlore.dev>
In-Reply-To: <220766@nixpkgs.nixlore.dev>
References: <220766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220766/commits/72094bce6397820ae517045d2a290c842d48e253
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly minor, see https://github.com/supercollider/sc3-plugins/releases/tag/Version-3.13.0
---
 .../interpreters/supercollider/plugins/sc3-plugins.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index c7058817722e..2881922aa1b2 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sc3-plugins";
-  version = "3.11.1";
+  version = "3.13.0";
 
   src = fetchurl {
     url = "https://github.com/supercollider/sc3-plugins/releases/download/Version-${version}/sc3-plugins-${version}-Source.tar.bz2";
-    sha256 = "sha256-JjUmu7PJ+x3yRibr+Av2gTREng51fPo7Rk+B4y2JvkQ=";
+    sha256 = "sha256-+N7rhh1ALipy21HUC0jEQ2kCYbWlOveJg9TPe6dnF6I=";
   };
 
   strictDeps = true;
