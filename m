From: "5A4B48" <hunsaker@ucar.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] updated sha256 hash
Date: Fri, 29 Oct 2021 15:32:48 +0000
Message-ID: <143683.patch.01dfe5f35312@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683/commits/01dfe5f353128d485a63998307378b81a6406b96
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/synergy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
index c8223a7a16ef..d2e365e09693 100644
--- a/pkgs/applications/misc/synergy/default.nix
+++ b/pkgs/applications/misc/synergy/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     repo = "synergy-core";
     rev = "${version}-stable";
     fetchSubmodules = true;
-    sha256 = "1hb62znagdbgs2yf9fp6mb7ixqya6lc4hjk2fhrfi07qy18dh537";
+    sha256 = "123p75rm22vb3prw1igh0yii2y4bvv7r18iykfvmnr41hh4w7z2";
   };
 
   patches = lib.optional stdenv.isDarwin ./macos_build_fix.patch;
