From: "Mrinal" <mrinal1892005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/system/ddrescueview/default.nix
Date: Tue, 11 Oct 2022 20:21:22 +0000
Message-ID: <195580.patch.1355d822b4be@nixpkgs.nixlore.dev>
In-Reply-To: <195580@nixpkgs.nixlore.dev>
References: <195580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195580/commits/1355d822b4bee037c92555bf715d46b3c3222f18
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/system/ddrescueview/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/system/ddrescueview/default.nix b/pkgs/tools/system/ddrescueview/default.nix
index 0583b87cef1d..c22c74cd4a84 100644
--- a/pkgs/tools/system/ddrescueview/default.nix
+++ b/pkgs/tools/system/ddrescueview/default.nix
@@ -5,7 +5,6 @@ stdenv.mkDerivation rec {
   version = "0.4.5";
 
   src = fetchurl {
-    name = "ddrescueview-${version}.tar.xz";
     url = "mirror://sourceforge/ddrescueview/ddrescueview-source-${version}.tar.xz";
     sha256 = "sha256-Vzg8OU5iYSzip5lDiwDG48Rlwx+bqUDgd/Yk4ucChGU=";
   };
