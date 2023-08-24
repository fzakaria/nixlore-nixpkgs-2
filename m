From: "sinanmohd" <sinan@firemail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] seatd: update meta.description
Date: Thu, 24 Aug 2023 13:01:00 +0000
Message-ID: <251162.patch.65ff294bb751@nixpkgs.nixlore.dev>
In-Reply-To: <251162@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162/commits/65ff294bb75167b2f4f444f0d29bd025afcabed7
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/seatd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
index 7cc2c967fe019..eb214760574ef 100644
--- a/pkgs/applications/misc/seatd/default.nix
+++ b/pkgs/applications/misc/seatd/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "A universal seat management library";
+    description = "A minimal seat management daemon, and a universal seat management library";
     changelog = "https://git.sr.ht/~kennylevinsen/seatd/refs/${finalAttrs.version}";
     homepage = "https://sr.ht/~kennylevinsen/seatd/";
     license = lib.licenses.mit;
