From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/graphics/pixel2svg/default.nix
Date: Tue, 26 Apr 2022 20:24:46 +0000
Message-ID: <170487.patch.6ec4d79ae246@nixpkgs.nixlore.dev>
In-Reply-To: <170487@nixpkgs.nixlore.dev>
References: <170487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170487/commits/6ec4d79ae2467b93406c6bb5f7ce6eb2f251653d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/pixel2svg/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/graphics/pixel2svg/default.nix b/pkgs/tools/graphics/pixel2svg/default.nix
index bfb00804b870..630e896ee75b 100644
--- a/pkgs/tools/graphics/pixel2svg/default.nix
+++ b/pkgs/tools/graphics/pixel2svg/default.nix
@@ -15,7 +15,6 @@ python310Packages.buildPythonPackage rec {
     homepage = "https://florian-berger.de/en/software/pixel2svg/";
     description = "Converts pixel art to SVG - pixel by pixel";
     license = licenses.gpl3Plus;
-    platform = platforms.all;
     maintainers = with maintainers; [ papojari ];
   };
 }
