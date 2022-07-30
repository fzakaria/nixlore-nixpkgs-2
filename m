From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phosh: 0.17.0 -> 0.20.0_beta2
Date: Sat, 30 Jul 2022 05:55:59 +0000
Message-ID: <183906.patch.dcaaafb062db@nixpkgs.nixlore.dev>
In-Reply-To: <183906@nixpkgs.nixlore.dev>
References: <183906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183906/commits/dcaaafb062db3f08e490100441e013b43d523a2a
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/phosh/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 6a37809bb5f5..7420a175866a 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -27,20 +27,21 @@
 , networkmanager
 , polkit
 , libsecret
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
   pname = "phosh";
-  version = "0.17.0";
+  version = "0.20.0_beta2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     group = "World";
     owner = "Phosh";
     repo = pname;
-    rev = "v${version}";
+    rev = "96163fd6ae8aae3fbb7377528d857b5b14581f31";
     fetchSubmodules = true; # including gvc and libcall-ui which are designated as subprojects
-    sha256 = "sha256-o/0NJZo1EPpXguN/tkUc+/9XaVTQWaLGe+2pU0B91Cg=";
+    sha256 = "sha256-NTDxba93mkidGOpLyhblnNkA9kFssSvI2m6GsBi3j+Y=";
   };
 
   nativeBuildInputs = [
