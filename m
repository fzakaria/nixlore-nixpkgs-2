From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] surge-XT: 1.1.0 -> 1.1.2
Date: Sat, 06 Aug 2022 10:05:24 +0000
Message-ID: <185400.patch.b77f97633b5e@nixpkgs.nixlore.dev>
In-Reply-To: <185400@nixpkgs.nixlore.dev>
References: <185400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185400/commits/b77f97633b5e5d7a2eca3fce366fc7a4711d908f
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/surge-XT/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/surge-XT/default.nix b/pkgs/applications/audio/surge-XT/default.nix
index c5d8135f1e36..8d333d714de1 100644
--- a/pkgs/applications/audio/surge-XT/default.nix
+++ b/pkgs/applications/audio/surge-XT/default.nix
@@ -37,14 +37,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "surge-XT";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "surge-synthesizer";
     repo = "surge";
     rev = "release_xt_${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-UJYQdlJl7UXClv8+LTo2l2NHbIrWbYj2bNlO3ODCHKE=";
+    sha256 = "sha256-rgTasYdNd0vz4JIGU8lDijVXRWFK6g6R+pJ7VFoWWgg=";
   };
 
   nativeBuildInputs = [
