From: "Sam Hofius" <sam@samhofi.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase-gui: 5.6.1 -> 5.7.1
Date: Wed, 14 Jul 2021 00:24:12 +0000
Message-ID: <130142.patch.26a70a63cdb9@nixpkgs.nixlore.dev>
In-Reply-To: <130142@nixpkgs.nixlore.dev>
References: <130142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130142/commits/26a70a63cdb9f846c4a11847fe062c9705ba82a9
X-GitHub-Login: kf5grd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/gui.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index 3032c18427ad..7a19a439a8eb 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -4,17 +4,17 @@
 , runtimeShell, gsettings-desktop-schemas }:
 
 let
-  versionSuffix = "20210125164223.f3b21527b9";
+  versionSuffix = "20210623205749.763227b4c6";
 in
 
 stdenv.mkDerivation rec {
   pname = "keybase-gui";
-  version = "5.6.1"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
+  version = "5.7.1"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
 
   src = fetchurl {
 
     url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
-    sha256 = "12ckfd02j0f3p3pdlwc640f61z1wzblf2414h6fkf5vzd289h35p";
+    sha256 = "0ajpkidbzfwhi7q018wriws0n3amcy9g3mfiqm13cpz0q6vkjx83";
   };
 
   nativeBuildInputs = [
