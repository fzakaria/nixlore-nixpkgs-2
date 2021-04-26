From: "Mihai Fufezan" <36706276+fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/graphics/openboard/default.nix
Date: Mon, 26 Apr 2021 08:29:24 +0000
Message-ID: <120701.patch.b15302a4d32b@nixpkgs.nixlore.dev>
In-Reply-To: <120701@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701/commits/b15302a4d32b3ebe24872e61d852bb4df527d266
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/graphics/openboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index 73166ea4d527..e1dda5000fa4 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -96,7 +96,7 @@ in mkDerivation rec {
     install -m644 resources/linux/openboard-ubz.xml $out/opt/openboard/etc/
     install -Dm644 resources/images/OpenBoard.png $out/share/icons/hicolor/64x64/apps/OpenBoard.png
 
-    runHook postBuild
+    runHook postInstall
   '';
 
   dontWrapQtApps = true;
