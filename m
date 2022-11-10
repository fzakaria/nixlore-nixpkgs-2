From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/electronics/flopoco/default.nix
Date: Thu, 10 Nov 2022 01:36:50 +0000
Message-ID: <200459.patch.61c1033a188a@nixpkgs.nixlore.dev>
In-Reply-To: <200459@nixpkgs.nixlore.dev>
References: <200459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200459/commits/61c1033a188a88b7e881336cb74a6fa94bc8fa2a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/flopoco/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/flopoco/default.nix b/pkgs/applications/science/electronics/flopoco/default.nix
index 89f739be71c5..7ce1087209e2 100644
--- a/pkgs/applications/science/electronics/flopoco/default.nix
+++ b/pkgs/applications/science/electronics/flopoco/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "The FloPoCo arithmetic core generator";
-    homepage = "http://flopoco.org";
+    homepage = "https://flopoco.org/";
     license = licenses.unfree;
     platforms = platforms.unix;
     maintainers = with maintainers; [ wegank ];
