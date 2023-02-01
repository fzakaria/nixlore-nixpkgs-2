From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-workbench: mark broken
Date: Wed, 01 Feb 2023 13:17:46 +0000
Message-ID: <213969.patch.4be31be2ae1c@nixpkgs.nixlore.dev>
In-Reply-To: <213969@nixpkgs.nixlore.dev>
References: <213969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213969/commits/4be31be2ae1c113811e91037d1a3dedc850c6fa2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mysql-workbench/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/mysql-workbench/default.nix b/pkgs/applications/misc/mysql-workbench/default.nix
index bc6a4817087c..3f420925378a 100644
--- a/pkgs/applications/misc/mysql-workbench/default.nix
+++ b/pkgs/applications/misc/mysql-workbench/default.nix
@@ -190,5 +190,7 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = [ ];
     platforms = platforms.linux;
+    # https://github.com/NixOS/nixpkgs/issues/202872
+    broken = true;
   };
 }
