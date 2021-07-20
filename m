From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] github-desktop: fixed
Date: Tue, 20 Jul 2021 12:41:38 +0000
Message-ID: <130774.patch.24211692de75@nixpkgs.nixlore.dev>
In-Reply-To: <130774@nixpkgs.nixlore.dev>
References: <130774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130774/commits/24211692de75cac3c23d821898c287d86e50815a
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/github-desktop/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
index eb3d3fac966e..b993ea86842f 100644
--- a/pkgs/applications/version-management/github-desktop/default.nix
+++ b/pkgs/applications/version-management/github-desktop/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , autoPatchelfHook
 , wrapGAppsHook
-, gnome3
+, gnome
 , libsecret
 , git
 , curl
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gnome3.gnome-keyring
+    gnome.gnome-keyring
     xlibs.libXdamage
     xlibs.libX11
     libsecret
