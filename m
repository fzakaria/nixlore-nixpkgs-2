From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: 1.3.37 -> 1.3.38
Date: Tue, 14 Mar 2023 06:05:52 +0000
Message-ID: <221117.patch.107df2f7c20b@nixpkgs.nixlore.dev>
In-Reply-To: <221117@nixpkgs.nixlore.dev>
References: <221117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221117/commits/107df2f7c20b5ef6fa5b17ea09f0cbc837f7ca83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/s2n-tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index ddf4257afeee..09bd7c1cac48 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.3.37";
+  version = "1.3.38";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-NqOr2R61s4aUjHWI2QkyLpxUm/+c4vkAUg+UDduu3j4=";
+    sha256 = "sha256-i4mY6c6YUQvqbH82MGGuHEfsCUDSBQbjtJjeRBkOEf4=";
   };
 
   nativeBuildInputs = [ cmake ];
