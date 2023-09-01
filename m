From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyber: unstable-2023-08-24 -> unstable-2023-09-01
Date: Fri, 01 Sep 2023 18:53:19 +0000
Message-ID: <252828.patch.9fcb9d577fe7@nixpkgs.nixlore.dev>
In-Reply-To: <252828@nixpkgs.nixlore.dev>
References: <252828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252828/commits/9fcb9d577fe7376111bfb75f14ac76bfede44272
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fubark/cyber/compare/be76bc13590285cffa502c3c97470a80ff1f27bd...1dae891be5ca1e64ad8ab9d60be0b30e1ef28439
---
 pkgs/development/interpreters/cyber/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/cyber/default.nix b/pkgs/development/interpreters/cyber/default.nix
index 4d756b152d44e..52845f844a878 100644
--- a/pkgs/development/interpreters/cyber/default.nix
+++ b/pkgs/development/interpreters/cyber/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cyber";
-  version = "unstable-2023-08-24";
+  version = "unstable-2023-09-01";
 
   src = fetchFromGitHub {
     owner = "fubark";
     repo = "cyber";
-    rev = "be76bc13590285cffa502c3c97470a80ff1f27bd";
-    hash = "sha256-DhGp+vHz+FfF9ZGopQshF2t0Q4/yeN7CEpIlPliPBgQ=";
+    rev = "1dae891be5ca1e64ad8ab9d60be0b30e1ef28439";
+    hash = "sha256-5GCIdk6XCJIXZLFsNMzo15Qhtj7zd/DOcARe8GXF2lc=";
   };
 
   nativeBuildInputs = [
