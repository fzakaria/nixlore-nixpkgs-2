From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: unstable-2023-01-17 -> unstable-2023-03-06
Date: Tue, 07 Mar 2023 10:37:26 +0000
Message-ID: <219966.patch.2b199e366777@nixpkgs.nixlore.dev>
In-Reply-To: <219966@nixpkgs.nixlore.dev>
References: <219966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219966/commits/2b199e366777d9e1e4faa81feaf5da7eae6f53fd
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/ladybird/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index da5f18386796..3acaa4835a2d 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "ladybird";
-  version = "unstable-2023-01-17";
+  version = "unstable-2023-03-06";
 
   src = fetchFromGitHub {
     owner = "SerenityOS";
     repo = "serenity";
-    rev = "45e85d20b64862df119f643f24e2d500c76c58f3";
-    hash = "sha256-n2mLg9wNfdMGsJuGj+ukjto9qYjGOIz4cZjgvMGQUrY=";
+    rev = "2258fc273c9eb0db404a8020b8621fab31d1f7f7";
+    hash = "sha256-bwyk2RWXAPte+h0gGHuVN9raemHsKrYC/32wkZtYfYU=";
   };
 
   sourceRoot = "source/Ladybird";
