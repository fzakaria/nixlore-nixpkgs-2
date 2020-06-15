From: "Narazaki, Shuji" <shujinarazaki@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadical: 1.2.1 -> 1.3.0
Date: Mon, 15 Jun 2020 14:07:37 +0000
Message-ID: <90491.patch.d6c90aea17d2@nixpkgs.nixlore.dev>
In-Reply-To: <90491@nixpkgs.nixlore.dev>
References: <90491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90491/commits/d6c90aea17d20061763a8079303fcaadccbd6090
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/cadical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
index 6a90f50b5aa3..d97c12469849 100644
--- a/pkgs/applications/science/logic/cadical/default.nix
+++ b/pkgs/applications/science/logic/cadical/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cadical";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "arminbiere";
     repo = "cadical";
     rev = "rel-${version}";
-    sha256 = "1a66xkw42ad330fvw8i0sawrmg913m8wrq5c85lw5qandkwvxdi6";
+    sha256 = "05lvnvapjawgkky38xknb9lgaliiwan4kggmb9yggl4ifpjrh8qf";
   };
 
   dontAddPrefix = true;
