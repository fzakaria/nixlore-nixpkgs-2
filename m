From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] deepin.deepin-music: 6.2.27 -> 6.2.28
Date: Thu, 29 Jun 2023 05:19:30 +0000
Message-ID: <240467.patch.a1b9fe3c1144@nixpkgs.nixlore.dev>
In-Reply-To: <240467@nixpkgs.nixlore.dev>
References: <240467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240467/commits/a1b9fe3c11444f0eeb652841f9227930ca1bd835
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxdeepin/deepin-music/compare/6.2.27...6.2.28
---
 pkgs/desktops/deepin/apps/deepin-music/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-music/default.nix b/pkgs/desktops/deepin/apps/deepin-music/default.nix
index ecd7fde5944d..fe39459ec046 100644
--- a/pkgs/desktops/deepin/apps/deepin-music/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-music/default.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-music";
-  version = "6.2.27";
+  version = "6.2.28";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-0adAAQe9WG1G+JcxD4ypYyYE4MrRijfuj/VBno2WsLk=";
+    sha256 = "sha256-rSaB8kIbpyPuhw3vWLWlXgY6xJpxLL8DktgcBoca0L0=";
   };
 
   postPatch = ''
