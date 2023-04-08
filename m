From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-bin: 7.2.0 -> 7.3.3
Date: Sat, 08 Apr 2023 05:55:20 +0000
Message-ID: <225262.patch.9a4496dfa498@nixpkgs.nixlore.dev>
In-Reply-To: <225262@nixpkgs.nixlore.dev>
References: <225262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225262/commits/9a4496dfa4989c52ffc4258a17114c3d816e3565
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/onlyoffice-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
index ba4a75ddfbaa..445232e4fb48 100644
--- a/pkgs/applications/office/onlyoffice-bin/default.nix
+++ b/pkgs/applications/office/onlyoffice-bin/default.nix
@@ -75,11 +75,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "onlyoffice-desktopeditors";
-  version = "7.2.0";
+  version = "7.3.3";
   minor = null;
   src = fetchurl {
     url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-    sha256 = "sha256-O9gC/b5/eZ1YImuXpEZOJhI1rzCNuFrm5IqablnYo9Y=";
+    sha256 = "sha256-6Ag+UQ0acAuVj2yLGXXM9VsIDI78ucJ1ladXjFv+aCo=";
   };
 
   nativeBuildInputs = [
