From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] Update pkgs/top-level/python-packages.nix
Date: Mon, 05 Jul 2021 17:06:25 +0000
Message-ID: <129344.patch.2592bba0e833@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/2592bba0e83348dc32e29ee6710f2d2163a77063
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21749bfbed08..ad7caa535999 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5338,7 +5338,7 @@ in {
 
   pyisy = callPackage ../development/python-modules/pyisy { };
 
-  PyInstaller = callPackage ../development/python-modules/PyInstaller { };
+  pyinstaller = callPackage ../development/python-modules/pyinstaller { };
 
   pyinstaller-hooks-contrib = callPackage ../development/python-modules/pyinstaller-hooks-contrib { };
 
