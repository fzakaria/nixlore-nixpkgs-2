From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] ysfx: fix version date
Date: Fri, 07 Aug 2026 01:27:14 +0000
Message-ID: <550063.patch.457eecab7667@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/457eecab7667d25c5f1512da1709454403e23553
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JoepVanlier/ysfx/commit/370c91915b0f26f5051705620b0712d06753bd41 was made at 2026-02-25
---
 pkgs/by-name/ys/ysfx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index edeacea28146..e83d88923ebb 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation rec {
   pname = "ysfx";
-  version = "0-unstable-2026-03-13";
+  version = "0-unstable-2026-02-25";
 
   src = fetchFromGitHub {
     owner = "JoepVanlier";
