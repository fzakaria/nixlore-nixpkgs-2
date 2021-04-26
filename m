From: "Mihai Fufezan" <36706276+fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/graphics/openboard/default.nix
Date: Mon, 26 Apr 2021 08:29:23 +0000
Message-ID: <120701.patch.d1f0a17d399d@nixpkgs.nixlore.dev>
In-Reply-To: <120701@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701/commits/d1f0a17d399def947ffdbc2ac8bf040e478d5a78
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/graphics/openboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index 0aff3c997ffc..73166ea4d527 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -85,7 +85,7 @@ in mkDerivation rec {
   ];
 
   installPhase = ''
-    runHook preBuild
+    runHook preInstall
 
     lrelease OpenBoard.pro
 
