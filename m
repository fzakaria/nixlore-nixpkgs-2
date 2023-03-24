From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] tmpreaper: init at 1.6.17
Date: Fri, 24 Mar 2023 21:26:19 +0000
Message-ID: <222953.patch.e031fa422b16@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/e031fa422b169d970e24409ef916812267be121b
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides a program that can be used to clean out temporary-file directories.
---
 pkgs/tools/misc/tmpreaper/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index e9ad48411350..0bcb7766d3c6 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -23,12 +23,7 @@ stdenv.mkDerivation rec {
     url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
     sha256 = sha256-default;
   };
-
-  meta = {
-    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
-    homepage = "https://packages.debian.org/sid/tmpreaper";
-    description = "Clean up files in directories based on their age";
-    license = "GPL-2.0-only";
-  };
-
+  homepage = "https://packages.debian.org/sid/tmpreaper";
+  description = "Clean up files in directories based on their age";
+  license = "GPL-2.0-only";
 }
