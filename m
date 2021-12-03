From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isync: 1.4.3 -> 1.4.4 (security)
Date: Fri, 03 Dec 2021 13:01:44 +0000
Message-ID: <148431.patch.d2a6107e8e83@nixpkgs.nixlore.dev>
In-Reply-To: <148431@nixpkgs.nixlore.dev>
References: <148431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148431/commits/d2a6107e8e833f849661f595d33dc23439f817af
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-3657 and CVE-2021-44143
---
 pkgs/tools/networking/isync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
index a6181e6f2ded..1e6a54e7472d 100644
--- a/pkgs/tools/networking/isync/default.nix
+++ b/pkgs/tools/networking/isync/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "isync";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/isync/${pname}-${version}.tar.gz";
-    sha256 = "024p3glj4p7fhrssw5sr55arls9zna1igxxrspxlfd6sbds21ixl";
+    sha256 = "sha256-fDJziU8i6YMwozAFHp2UL9n/vAK5GVLC8YlqXDfnAP8=";
   };
 
   nativeBuildInputs = [ pkg-config perl ];
