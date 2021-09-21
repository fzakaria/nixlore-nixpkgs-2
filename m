From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/embedded/tytools/default.nix
Date: Tue, 21 Sep 2021 11:36:49 +0000
Message-ID: <138799.patch.d9787da0b7ce@nixpkgs.nixlore.dev>
In-Reply-To: <138799@nixpkgs.nixlore.dev>
References: <138799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138799/commits/d9787da0b7ce2e28a34819b24c37973d8f4dfd5b
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/tytools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
index a26572ca7f90..027cfde2669a 100644
--- a/pkgs/development/embedded/tytools/default.nix
+++ b/pkgs/development/embedded/tytools/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "Collection of tools to manage Teensy boards";
     homepage = "https://koromix.dev/tytools";
     license = licenses.unlicense;
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ ahuzik ];
   };
 }
