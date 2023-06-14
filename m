From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] faircamp: fix build
Date: Wed, 14 Jun 2023 23:33:38 +0000
Message-ID: <237849.patch.9690e81b426e@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/9690e81b426edf9a8b5e47c7c21369b5b896d6f9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/faircamp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/faircamp/default.nix b/pkgs/applications/misc/faircamp/default.nix
index 0df585ab33ca..d4c13bc26fcc 100644
--- a/pkgs/applications/misc/faircamp/default.nix
+++ b/pkgs/applications/misc/faircamp/default.nix
@@ -7,6 +7,7 @@
 , libopus
 , vips
 , ffmpeg
+, zstd
 , callPackage
 , unstableGitUpdater
 }:
@@ -39,6 +40,7 @@ rustPlatform.buildRustPackage {
     glib
     libopus
     vips
+    zstd
   ];
 
   postInstall = ''
