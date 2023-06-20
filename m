From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usrsctp: 0.9.5.0 -> unstable-2023-05-24
Date: Tue, 20 Jun 2023 19:42:00 +0000
Message-ID: <238812.patch.01ca87c2f8b4@nixpkgs.nixlore.dev>
In-Reply-To: <238812@nixpkgs.nixlore.dev>
References: <238812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238812/commits/01ca87c2f8b416894a89d7a6b044fa7df6ca1d41
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/usrsctp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/usrsctp/default.nix b/pkgs/development/libraries/usrsctp/default.nix
index af8979c79d13..b54a84e6528c 100644
--- a/pkgs/development/libraries/usrsctp/default.nix
+++ b/pkgs/development/libraries/usrsctp/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "usrsctp";
-  version = "0.9.5.0";
+  version = "unstable-2023-05-24";
 
   src = fetchFromGitHub {
     owner = "sctplab";
     repo = "usrsctp";
-    rev = version;
-    sha256 = "10ndzkip8blgkw572n3dicl6mgjaa7kygwn3vls80liq92vf1sa9";
+    rev = "ac559d2a95277e5e0827e9ee5a1d3b1b50e0822a";
+    hash = "sha256-CIdLGBVCVjz3LFAZXc0IcYsQUOG2NpgEHsWNpzs97gI=";
   };
 
   nativeBuildInputs = [ cmake ];
