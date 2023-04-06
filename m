From: "Ag" <aravindmallapureddy@juspay.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Changed luabind source.
Date: Thu, 06 Apr 2023 15:14:19 +0000
Message-ID: <225009.patch.7f1800504722@nixpkgs.nixlore.dev>
In-Reply-To: <225009@nixpkgs.nixlore.dev>
References: <225009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225009/commits/7f1800504722d4dbdc30ea2333866785a87f848a
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/luabind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
index b6b1ef9e6a12..98787acc00d8 100644
--- a/pkgs/development/libraries/luabind/default.nix
+++ b/pkgs/development/libraries/luabind/default.nix
@@ -5,9 +5,9 @@ stdenv.mkDerivation rec {
   version = "0.9.1";
 
   src = fetchFromGitHub {
-    owner = "juspay";
+    owner = "Oberon00";
     repo = "luabind";
-    rev = "darwin";
+    rev = "v${version}";
     sha256 = "sha256-U2kJ/aMszto9hmcDDhabqaB63WmLpjMn5AEJ31j+RbI=";
   };
 
