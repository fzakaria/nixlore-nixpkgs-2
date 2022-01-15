From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update pkgs/applications/misc/pdfstudioviewer/default.nix
Date: Sat, 15 Jan 2022 20:01:59 +0000
Message-ID: <155146.patch.05ad6b0a111a@nixpkgs.nixlore.dev>
In-Reply-To: <155146@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146/commits/05ad6b0a111a702cd044928057bd4b02ddecbc9d
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudioviewer/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
index d59685c0b403..c4dd518955e4 100644
--- a/pkgs/applications/misc/pdfstudioviewer/default.nix
+++ b/pkgs/applications/misc/pdfstudioviewer/default.nix
@@ -17,8 +17,6 @@
 
 let
   year = "2021";
-  major = "1";
-  minor = "2";
 in stdenv.mkDerivation rec {
   pname = "pdfstudioviewer";
   version = "${year}.1.2";
