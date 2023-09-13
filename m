From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rojo: 7.2.1 -> 7.3.0
Date: Wed, 13 Sep 2023 01:46:14 +0000
Message-ID: <254860.patch.a5d508f5f5dc@nixpkgs.nixlore.dev>
In-Reply-To: <254860@nixpkgs.nixlore.dev>
References: <254860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254860/commits/a5d508f5f5dc3c2a32d2303da057df4502fb2e64
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rojo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
index c15cb643c6ee..243115237b71 100644
--- a/pkgs/development/tools/rojo/default.nix
+++ b/pkgs/development/tools/rojo/default.nix
@@ -12,17 +12,17 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rojo";
-  version = "7.2.1";
+  version = "7.3.0";
 
   src = fetchFromGitHub {
     owner = "rojo-rbx";
     repo = "rojo";
     rev = "v${version}";
-    sha256 = "sha256-Kmq/lBwayYkFU4mbjExj7M9wpg59OkIiTc+2ZrwpuBc=";
+    hash = "sha256-Lc69wuvcBOKAVcfDR1rbr8WeG0+/xPKM5hhpn4CSl5Q=";
     fetchSubmodules = true;
   };
 
-  cargoSha256 = "sha256-qx6Ja0DMe4cEmDSpovtY9T3+0nJS9XivR92K3UKgacE=";
+  cargoHash = "sha256-7G/tXs26/bdchdvh4WLyP/Klu/Ol/lZKupfMj9VzxYc=";
 
   nativeBuildInputs = [
     pkg-config
