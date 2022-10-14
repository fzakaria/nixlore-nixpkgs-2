From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bfcal: 1.0 -> 1.0.1
Date: Fri, 14 Oct 2022 19:49:32 +0000
Message-ID: <196045.patch.ed791bc57ef5@nixpkgs.nixlore.dev>
In-Reply-To: <196045@nixpkgs.nixlore.dev>
References: <196045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196045/commits/ed791bc57ef55de0d2a7a284e94639c3d337e7aa
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bfcal/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/bfcal/default.nix b/pkgs/applications/misc/bfcal/default.nix
index 9b77d1ebe3c1..4e229ebd5001 100644
--- a/pkgs/applications/misc/bfcal/default.nix
+++ b/pkgs/applications/misc/bfcal/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bfcal";
-  version = "1.0";
+  version = "1.0.1";
 
   src = fetchFromSourcehut {
     owner = "~bitfehler";
     repo = "bfcal";
     rev = "v${version}";
-    sha256 = "sha256-2z5ICVEZ55omwcoVWpac/HPwyKF9jDCYO78S9p21VMU=";
+    sha256 = "sha256-5xyBU+0XUNFUGgvw7U8YE64zncw6SvPmbJhc1LY2u/g=";
   };
 
   nativeBuildInputs = [
@@ -27,11 +27,6 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  postInstall = ''
-    mkdir -p $out/bin
-    install bfcal $out/bin
-  '';
-
   meta = with lib; {
     description = "Quickly display a calendar";
     homepage = "https://git.sr.ht/~bitfehler/bfcal";
