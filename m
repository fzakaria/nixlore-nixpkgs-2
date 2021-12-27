From: "Aadi Bajpai" <hello@aadibajpai.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_aocd:_pythonPackages_=E2=86=92_python3Packages?=
Date: Mon, 27 Dec 2021 01:40:36 +0000
Message-ID: <152304.patch.3415b50ab631@nixpkgs.nixlore.dev>
In-Reply-To: <152304@nixpkgs.nixlore.dev>
References: <152304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152304/commits/3415b50ab631ef6e665e0e74237e101e933346de
X-GitHub-Login: aadibajpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55a480c1cd76..42c57631f744 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -186,7 +186,7 @@ with pkgs;
 
   antsimulator = callPackage ../games/antsimulator { };
 
-  aocd = with pythonPackages; toPythonApplication aocd;
+  aocd = with python3Packages; toPythonApplication aocd;
 
   astrolog = callPackage ../applications/science/astronomy/astrolog { };
 
