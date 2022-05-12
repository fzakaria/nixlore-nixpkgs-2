From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/64] lie: remove useless text from longDescription
Date: Thu, 12 May 2022 06:18:25 +0000
Message-ID: <172663.patch.1c455058ec75@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/1c455058ec7537f9080aba346115848e508fccd9
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/LiE/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/LiE/default.nix b/pkgs/applications/science/math/LiE/default.nix
index 9b16fc1d67f6..c40139f01c16 100644
--- a/pkgs/applications/science/math/LiE/default.nix
+++ b/pkgs/applications/science/math/LiE/default.nix
@@ -14,9 +14,7 @@ stdenv.mkDerivation {
 
     longDescription = ''
       LiE is a computer algebra system that is specialised in computations
-      involving (reductive) Lie groups and their representations. It is
-      publically available for free in source code. For a description of its
-      characteristics, we refer to the following sources of information.
+      involving (reductive) Lie groups and their representations.
     ''; # take from the website
 
     platforms = lib.platforms.linux;
