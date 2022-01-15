From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update pkgs/applications/misc/pdfstudioviewer/default.nix
Date: Sat, 15 Jan 2022 20:01:57 +0000
Message-ID: <155146.patch.e14cabc709aa@nixpkgs.nixlore.dev>
In-Reply-To: <155146@nixpkgs.nixlore.dev>
References: <155146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155146/commits/e14cabc709aa762a06dfbe4dbe922481ba8f7832
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/misc/pdfstudioviewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfstudioviewer/default.nix b/pkgs/applications/misc/pdfstudioviewer/default.nix
index c713a11e9a61..f9f464f8bc91 100644
--- a/pkgs/applications/misc/pdfstudioviewer/default.nix
+++ b/pkgs/applications/misc/pdfstudioviewer/default.nix
@@ -21,7 +21,7 @@ let
   minor = "2";
 in stdenv.mkDerivation rec {
   pname = "pdfstudioviewer";
-  version = "${year}.${major}.${minor}";
+  version = "${year}.1.2";
   autoPatchelfIgnoreMissingDeps = true;
 
   src = fetchurl {
