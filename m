From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/compilers/edk2/default.nix
Date: Mon, 01 Nov 2021 16:11:34 +0000
Message-ID: <144137.patch.9cade6c15517@nixpkgs.nixlore.dev>
In-Reply-To: <144137@nixpkgs.nixlore.dev>
References: <144137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137/commits/9cade6c155174a31c2fe504f3a496b5546dbf098
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/edk2/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 99c329200b18..a2ae6e544d7c 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -40,7 +40,6 @@ edk2 = buildStdenv.mkDerivation {
 
   # submodules
   src = fetchFromGitHub {
-    url = "https://github.com/tianocore/edk2";
     owner = "tianocore";
     repo = "edk2";
     rev = "edk2-stable${edk2.version}";
