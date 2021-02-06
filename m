From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/h3/default.nix
Date: Sat, 06 Feb 2021 00:58:47 +0000
Message-ID: <112091.patch.6e2bb9cac9dc@nixpkgs.nixlore.dev>
In-Reply-To: <112091@nixpkgs.nixlore.dev>
References: <112091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112091/commits/6e2bb9cac9dc056ebbeb0c9cda534ec2946dcc95
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/h3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
index 71c31d2a6245..e66a3f5e9fcb 100644
--- a/pkgs/development/python-modules/h3/default.nix
+++ b/pkgs/development/python-modules/h3/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
         link_directories(${h3}/lib)
       '';
     in ''
-      rm -rf src/h3lib
+      rm -r src/h3lib
       substituteInPlace CMakeLists.txt --replace "add_subdirectory(src/h3lib)" "${cmakeCommands}"
     '';
 
