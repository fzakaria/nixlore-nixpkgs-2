From: "Danil" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] github-desktop: fixed
Date: Tue, 20 Jul 2021 12:41:39 +0000
Message-ID: <130774.patch.9ade67739b20@nixpkgs.nixlore.dev>
In-Reply-To: <130774@nixpkgs.nixlore.dev>
References: <130774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130774/commits/9ade67739b20ec94e93ea27accabda1e08e4def8
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/github-desktop/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
index b993ea86842f..650ec73619a6 100644
--- a/pkgs/applications/version-management/github-desktop/default.nix
+++ b/pkgs/applications/version-management/github-desktop/default.nix
@@ -9,7 +9,7 @@
 , curl
 , nss
 , nspr
-, xlibs
+, xorg
 , libdrm
 , alsa-lib
 , cups
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gnome.gnome-keyring
-    xlibs.libXdamage
-    xlibs.libX11
+    xorg.libXdamage
+    xorg.libX11
     libsecret
     git
     curl
