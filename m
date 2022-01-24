From: "Jonasmadsen" <36917429+Jonasmadsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/archivebox/default.nix
Date: Mon, 24 Jan 2022 14:06:48 +0000
Message-ID: <156520.patch.209391e11e17@nixpkgs.nixlore.dev>
In-Reply-To: <156520@nixpkgs.nixlore.dev>
References: <156520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156520/commits/209391e11e17605bfb9b9116f5a67c314c870955
X-GitHub-Login: Jonasmadsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/archivebox/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
index 0998f508b76b..4df761df32fe 100644
--- a/pkgs/applications/misc/archivebox/default.nix
+++ b/pkgs/applications/misc/archivebox/default.nix
@@ -22,9 +22,7 @@ let
       sha256 = "sha256-Ms55Lum2oMu+w0ASPiKayfdl3/jCpK6SR6FLK6OjZac=";
     };
   });
-  django-extensions' = django-extensions.overrideAttrs (oldAttrs: rec {
-    propagatedBuildInputs = [];
-  });
+  django-extensions' = django-extensions.override { django = django_3'; };
 in
 
 buildPythonApplication rec {
