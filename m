From: "DarkOnion0" <Darkgenius1@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 15.8.7 -> 16.0.0
Date: Sat, 18 Dec 2021 19:43:15 +0000
Message-ID: <151229.patch.09b8e7c89bcb@nixpkgs.nixlore.dev>
In-Reply-To: <151229@nixpkgs.nixlore.dev>
References: <151229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151229/commits/09b8e7c89bcb9eca85c5d69a3e9961decbe3c232
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/drawio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
index c05342a2e10d..3ba9c2db4b0a 100644
--- a/pkgs/applications/graphics/drawio/default.nix
+++ b/pkgs/applications/graphics/drawio/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "drawio";
-  version = "15.8.7";
+  version = "16.0.0";
 
   src = fetchurl {
     url = "https://github.com/jgraph/drawio-desktop/releases/download/v${version}/drawio-x86_64-${version}.rpm";
-    sha256 = "532f9926b4b055cbb741a778d57df42c65c5af82d0a8829e87324eb5e82025e3";
+    sha256 = "4fae34cf49ece02dd4c7a3cd6c9bf3a3cbda0d555b819482edf886afb164ba4d";
   };
 
   nativeBuildInputs = [
