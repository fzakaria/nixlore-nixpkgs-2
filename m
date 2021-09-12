From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] cudatoolkit: make 11_4 as default 11
Date: Sun, 12 Sep 2021 18:02:58 +0000
Message-ID: <137553.patch.7f98fe1ebdd7@nixpkgs.nixlore.dev>
In-Reply-To: <137553@nixpkgs.nixlore.dev>
References: <137553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137553/commits/7f98fe1ebdd7f551fe698ec704c648d7aec8a2a7
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index 1747f16f12d1..ff2678b2f095 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -72,5 +72,5 @@ rec {
     gcc = gcc10; # can bump to 11 along with stdenv.cc
   };
 
-  cudatoolkit_11 = cudatoolkit_11_2;
+  cudatoolkit_11 = cudatoolkit_11_4;
 }
