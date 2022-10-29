From: "Erik Rodriguez" <rodrgz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fuzzel: 1.7.0 -> 1.8.1
Date: Sat, 29 Oct 2022 14:55:58 +0000
Message-ID: <198476.patch.d66cba58ada3@nixpkgs.nixlore.dev>
In-Reply-To: <198476@nixpkgs.nixlore.dev>
References: <198476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198476/commits/d66cba58ada3e30751e8e40b82ca77b08a21d1a8
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additions, changes and fixes:
https://codeberg.org/dnkl/fuzzel/releases/tag/1.8.0
https://codeberg.org/dnkl/fuzzel/releases/tag/1.8.1
---
 pkgs/applications/misc/fuzzel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
index 459a8c2a9e50..522c47d93463 100644
--- a/pkgs/applications/misc/fuzzel/default.nix
+++ b/pkgs/applications/misc/fuzzel/default.nix
@@ -24,14 +24,14 @@ assert svgSupport -> enableCairo;
 
 stdenv.mkDerivation rec {
   pname = "fuzzel";
-  version = "1.7.0";
+  version = "1.8.1";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "dnkl";
     repo = "fuzzel";
     rev = version;
-    sha256 = "1261gwxiky37pvzmmbrpml1psa22kkglb141ybj1fbnwg6j7jvlf";
+    sha256 = "0c1843wkjdnnb4880gmf4wa2h6k3l16f9wwrjqqlzzbvblhxcv9d";
   };
 
   nativeBuildInputs = [
