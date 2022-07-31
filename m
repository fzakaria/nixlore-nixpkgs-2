From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixiewps: change owner's github username
Date: Sun, 31 Jul 2022 11:19:20 +0000
Message-ID: <184201.patch.ec8caf1ea118@nixpkgs.nixlore.dev>
In-Reply-To: <184201@nixpkgs.nixlore.dev>
References: <184201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184201/commits/ec8caf1ea118cbc0499205a5740f9bc937374682
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pixiewps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/pixiewps/default.nix b/pkgs/tools/networking/pixiewps/default.nix
index 561daacfd530..e1f66c931ecf 100644
--- a/pkgs/tools/networking/pixiewps/default.nix
+++ b/pkgs/tools/networking/pixiewps/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   pname = "pixiewps";
   version = "1.2.2";
   src = fetchFromGitHub {
-    owner = "wiire";
+    owner = "wiire-a";
     repo = "pixiewps";
     rev = "v${version}";
     sha256 = "09znnj7p8cks7zxzklkdm4zy2qnp92vhngm9r0zfgawnl2b4r2aw";
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "An offline WPS bruteforce utility";
-    homepage = "https://github.com/wiire/pixiewps";
+    homepage = "https://github.com/wiire-a/pixiewps";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.nico202 ];
     platforms = lib.platforms.all;
