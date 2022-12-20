From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typeshare: 1.0.0 -> 1.0.1
Date: Tue, 20 Dec 2022 22:13:17 +0000
Message-ID: <207051.patch.30a5beb52ca5@nixpkgs.nixlore.dev>
In-Reply-To: <207051@nixpkgs.nixlore.dev>
References: <207051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207051/commits/30a5beb52ca5796e5c93f1db8d5b966ac109f7d5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/typeshare/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/rust/typeshare/default.nix b/pkgs/development/tools/rust/typeshare/default.nix
index 2dc405b85134..6e96bf72bbad 100644
--- a/pkgs/development/tools/rust/typeshare/default.nix
+++ b/pkgs/development/tools/rust/typeshare/default.nix
@@ -2,22 +2,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "typeshare";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchCrate {
     inherit version;
     pname = "typeshare-cli";
-    sha256 = "sha256-KDmE5f9B2lNVbjdF8d81NTJIwpvPhsoLMA8w7iYIIl8=";
+    sha256 = "sha256-SbTI7170Oc1e09dv4TvUwByG3qkyAL5YXZ96NzI0FSI=";
   };
 
-  cargoSha256 = "sha256-b983tSue9WHkPrcIhp5QSjwj+lESURUYueebjXUWMJY=";
+  cargoSha256 = "sha256-5EhXw2WcRJqCbdMvOtich9EYQqi0uwCH1a1XXIo8aAo=";
 
   buildFeatures = [ "go" ];
 
-  postInstall = ''
-    ln -s $out/bin/typeshare{-cli,}
-  '';
-
   meta = with lib; {
     description = "Command Line Tool for generating language files with typeshare";
     homepage = "https://github.com/1password/typeshare";
