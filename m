From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tennix: avoid URL literal"
Date: Thu, 22 Dec 2022 19:50:48 +0000
Message-ID: <207318.patch.e2636036a351@nixpkgs.nixlore.dev>
In-Reply-To: <207318@nixpkgs.nixlore.dev>
References: <207318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207318/commits/e2636036a3514219dae6f91e8796d3594ab1da4c
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 92b4f173803f65531e066321934e7d1ee7eb5090.
---
 pkgs/games/tennix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/tennix/default.nix b/pkgs/games/tennix/default.nix
index e5b2b358f329..bfcdb9c4c55d 100644
--- a/pkgs/games/tennix/default.nix
+++ b/pkgs/games/tennix/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "1.3.1";
 
   src = fetchgit {
-    url = "git://repo.or.cz/tennix.git";
+    url = git://repo.or.cz/tennix.git;
     rev = "refs/tags/tennix-${version}";
     sha256 = "sha256-U5+S1jEeg+7gdM1++dln6ePTqxZu2Zt0oUrH3DIlkgk=";
   };
