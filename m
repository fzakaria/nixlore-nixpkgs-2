From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcint: 4.1.1 -> 4.1.3
Date: Tue, 27 Apr 2021 05:40:50 +0000
Message-ID: <120823.patch.dc528cab1f5c@nixpkgs.nixlore.dev>
In-Reply-To: <120823@nixpkgs.nixlore.dev>
References: <120823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120823/commits/dc528cab1f5ce1e0407978bc17b6bbbdba845f6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
index d0fc8c3c4a27..03238aa23dde 100644
--- a/pkgs/development/libraries/libcint/default.nix
+++ b/pkgs/development/libraries/libcint/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libcint";
-  version = "4.1.1";
+  version = "4.1.3";
 
   src = fetchFromGitHub {
     owner = "sunqm";
     repo = "libcint";
     rev = "v${version}";
-    sha256 = "sha256-HBZ/VMuTLAYpqcIPzQ4JbsMSXsI/sKc14ZFpbVhQF/g=";
+    sha256 = "sha256-5LA6/Tzm614dkfKNtI+Q6eMmRbHLbqpnL4JbkAEIYDY=";
   };
 
   nativeBuildInputs = [ cmake ];
