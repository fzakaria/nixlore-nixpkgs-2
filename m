From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddnet: remove unneeded cmakeFlags
Date: Wed, 26 Oct 2022 15:42:06 +0000
Message-ID: <197929.patch.9c89d9e1fe8d@nixpkgs.nixlore.dev>
In-Reply-To: <197929@nixpkgs.nixlore.dev>
References: <197929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197929/commits/9c89d9e1fe8d32c2f91c75e9ae3f75da322b125c
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ddnet/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
index 1b5a2785f255..4a1cbf08c534 100644
--- a/pkgs/games/ddnet/default.nix
+++ b/pkgs/games/ddnet/default.nix
@@ -63,9 +63,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa OpenGL Security ];
 
   cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
     "-DAUTOUPDATE=OFF"
-    "-GNinja"
   ];
 
   postPatch = ''
