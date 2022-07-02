From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materia-kde-theme: 20210814 -> 20220607
Date: Sat, 02 Jul 2022 22:24:10 +0000
Message-ID: <179960.patch.2f2e6446446e@nixpkgs.nixlore.dev>
In-Reply-To: <179960@nixpkgs.nixlore.dev>
References: <179960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179960/commits/2f2e6446446e7dc3fd49a1613de70883d53b770e
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PapirusDevelopmentTeam/materia-kde/releases/tag/20220607
---
 pkgs/data/themes/materia-kde/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/themes/materia-kde/default.nix b/pkgs/data/themes/materia-kde/default.nix
index a50cadb06769..67efef725af5 100644
--- a/pkgs/data/themes/materia-kde/default.nix
+++ b/pkgs/data/themes/materia-kde/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "materia-kde-theme";
-  version = "20210814";
+  version = "20220607";
 
   src = fetchFromGitHub {
     owner = "PapirusDevelopmentTeam";
     repo = "materia-kde";
     rev = version;
-    sha256 = "KfC1nB5WUcYixqSy5XCP+6Uqhs07Y3p2F1H+5HB8wAg=";
+    sha256 = "sha256-xshkp1Y5V8A3Fj4HCkmFpWcw3xEuNyRJqOLBkIKhwpQ=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
