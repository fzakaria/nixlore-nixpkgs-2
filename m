From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/applications/audio/strawberry/default.nix
Date: Sun, 28 Mar 2021 14:41:33 +0000
Message-ID: <117889.patch.41b9597355a5@nixpkgs.nixlore.dev>
In-Reply-To: <117889@nixpkgs.nixlore.dev>
References: <117889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117889/commits/41b9597355a5610a420be87b6c810202dfdc6e30
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/strawberry/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index c91bdf9b79d6..76ed0e9cc1fe 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -78,8 +78,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     cmake ninja pkg-config qttools
-  ]
-  ++ lib.optionals stdenv.isLinux [
+  ] ++ lib.optionals stdenv.isLinux [
     util-linux
   ];
 
