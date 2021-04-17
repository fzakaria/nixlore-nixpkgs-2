From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/build-managers/remake/default.nix
Date: Sat, 17 Apr 2021 18:23:32 +0000
Message-ID: <119737.patch.42f339e2143d@nixpkgs.nixlore.dev>
In-Reply-To: <119737@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737/commits/42f339e2143d2c234cb1860b063df926320a2357
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/remake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/remake/default.nix b/pkgs/development/tools/build-managers/remake/default.nix
index 6e4a483c53ff..dc3920d17474 100644
--- a/pkgs/development/tools/build-managers/remake/default.nix
+++ b/pkgs/development/tools/build-managers/remake/default.nix
@@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
   ];
-  buildInputs = [ readline ] ++
-      lib.optionals guileSupport [ guile ];
+  buildInputs = [ readline ]
+    ++ lib.optionals guileSupport [ guile ];
 
   # make check fails, see https://github.com/rocky/remake/issues/117
 
