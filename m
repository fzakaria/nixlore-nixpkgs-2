From: "Derek Guenther" <dguenther9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvscode-server: 1.62.3 -> 1.63.0
Date: Sat, 11 Dec 2021 20:37:25 +0000
Message-ID: <150299.patch.9496166830f4@nixpkgs.nixlore.dev>
In-Reply-To: <150299@nixpkgs.nixlore.dev>
References: <150299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150299/commits/9496166830f4d6789a41cf45188422aa364b90b7
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 67f525d46a07..e1c515afa3af 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -26,13 +26,13 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "openvscode-server";
-  version = "1.62.3";
+  version = "1.63.0";
 
   src = fetchFromGitHub {
     owner = "gitpod-io";
     repo = "openvscode-server";
     rev = "openvscode-server-v${version}";
-    sha256 = "0822181gbd6y8bzn65liv7prqv7pg067sbl8nac02zg7268qwi6j";
+    sha256 = "1pc1di4i4l0swjqf64yzniz6103mzcgynrd9x8ndvafpy6a5k9g2";
   };
 
   yarnCache = stdenv.mkDerivation {
@@ -55,7 +55,7 @@ in stdenv.mkDerivation rec {
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "0rmcixcn7lmrndb2pq0x895qp34hc271h1j0n3xq9rv603v1ayvk";
+    outputHash = "1n0xcy17zq7jipy23jaysaqkwf167n834nb6qfyskhh4b8nx48fc";
   };
 
   # Extract the Node.js source code which is used to compile packages with
