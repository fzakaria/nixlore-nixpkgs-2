From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixUnstable: 2.6pre20211217 -> 2.7pre20220124
Date: Tue, 25 Jan 2022 02:34:32 +0000
Message-ID: <156648.patch.b5fc7509659c@nixpkgs.nixlore.dev>
In-Reply-To: <156648@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648/commits/b5fc7509659c59884b806dfcc8a26735bd281ae2
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index f291e90971dc..bf2186a99faa 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -283,14 +283,13 @@ in rec {
   };
 
   nixUnstable = lib.lowPrio (buildNix rec {
-    version = "2.6";
-    suffix = "pre20211217_${lib.substring 0 7 src.rev}";
+    version = "2.7";
+    suffix = "pre20220124_${lib.substring 0 7 src.rev}";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "6e6e998930f0d7361d64644eb37d9134e74e8501";
-      sha256 = "sha256-RZSWOJUPkXIlMNYMC5a+WNrOjpqAHyhzyqD57BGfNY8=";
+      rev = "0a70b37b5694c769fb855c1afe7642407d1db64f";
+      sha256 = "sha256-aOM9MPNlnWNMobx4CuD4JIXH2poRlG8AKkuxY7FysWg=";
     };
-    patches = [ installNlohmannJsonPatch ];
   });
 }
