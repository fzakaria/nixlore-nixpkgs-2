From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.attrsets.mainProgram: Improve description comment
Date: Sat, 18 Sep 2021 12:55:10 +0000
Message-ID: <138418.patch.49eb934f7ced@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418/commits/49eb934f7ced1e20446cbb230eedd19b9b46ab5c
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index f35a7f90c2eb..f57536c70ab0 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -496,7 +496,7 @@ rec {
   getDev = getOutput "dev";
   getMan = getOutput "man";
 
-  /* Get a package's main executable's path */
+  /* Get the path to a package's main executable */
   mainProgram = pkg:
     "${getBin pkg}/bin/${pkg.meta.mainProgram or (lib.getName pkg)}";
 
