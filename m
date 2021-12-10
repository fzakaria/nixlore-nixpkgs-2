From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fix eval
Date: Fri, 10 Dec 2021 20:59:24 +0000
Message-ID: <150130.patch.82d4ea8e05f3@nixpkgs.nixlore.dev>
In-Reply-To: <150130@nixpkgs.nixlore.dev>
References: <150130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150130/commits/82d4ea8e05f3b883dd32f0b356d7ac55ba9329bd
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guix/guix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guix/guix.nix b/pkgs/development/guix/guix.nix
index b0a4d3ce1183..75728e42363a 100644
--- a/pkgs/development/guix/guix.nix
+++ b/pkgs/development/guix/guix.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec
 
   meta = {
     description = "The GNU Guix package manager";
-    homepage = https://www.gnu.org/software/guix/;
+    homepage = "https://www.gnu.org/software/guix/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ johnazoidberg mohe2015 ];
     platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];
