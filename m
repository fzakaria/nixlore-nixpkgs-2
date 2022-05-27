From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/libdwarf/common.nix
Date: Fri, 27 May 2022 17:28:51 +0000
Message-ID: <174977.patch.4d90143d0d0c@nixpkgs.nixlore.dev>
In-Reply-To: <174977@nixpkgs.nixlore.dev>
References: <174977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174977/commits/4d90143d0d0c78d9386f640eaae2bb641a533ad4
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdwarf/common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libdwarf/common.nix b/pkgs/development/libraries/libdwarf/common.nix
index b02662cc66e5..7087e833c0ed 100644
--- a/pkgs/development/libraries/libdwarf/common.nix
+++ b/pkgs/development/libraries/libdwarf/common.nix
@@ -5,8 +5,7 @@ stdenv.mkDerivation rec {
   inherit version;
 
   src = fetchurl {
-    inherit url;
-    inherit sha512;
+    inherit url sha512;
   };
 
   configureFlags = [ "--enable-shared" "--disable-nonshared" ];
