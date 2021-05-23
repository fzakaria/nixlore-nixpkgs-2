From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] bwidget: revise formatting
Date: Sun, 23 May 2021 02:27:40 +0000
Message-ID: <124095.patch.f9ce367eb2b4@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095/commits/f9ce367eb2b42bb1860510332792f53a66f71d6c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/bwidget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
index 0cba8b21fe63..57af14440227 100644
--- a/pkgs/development/libraries/bwidget/default.nix
+++ b/pkgs/development/libraries/bwidget/default.nix
@@ -13,7 +13,7 @@ in tcl.mkTclDerivation {
   };
 
   dontBuild = true;
-  propagatedBuildInputs = [tk];
+  propagatedBuildInputs = [ tk ];
 
   installPhase = ''
     mkdir -p "$out/lib/${libPrefix}"
