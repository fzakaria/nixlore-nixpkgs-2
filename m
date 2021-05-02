From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: Haskell files. Add maralorn, declutter
Date: Sun, 02 May 2021 12:53:16 +0000
Message-ID: <121507.patch.95908a23cbda@nixpkgs.nixlore.dev>
In-Reply-To: <121507@nixpkgs.nixlore.dev>
References: <121507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121507/commits/95908a23cbda57449a29d8c62f230e097f00a8af
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 8c971b3921dd..ce3062ec4403 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -79,12 +79,9 @@
 /pkgs/development/tools/poetry2nix @adisbladis
 
 # Haskell
-/pkgs/development/compilers/ghc                       @cdepillabout @sternenseemann
-/pkgs/development/haskell-modules		      @cdepillabout @sternenseemann
-/pkgs/development/haskell-modules/default.nix	      @cdepillabout @sternenseemann
-/pkgs/development/haskell-modules/generic-builder.nix @cdepillabout @sternenseemann
-/pkgs/development/haskell-modules/hoogle.nix	      @cdepillabout @sternenseemann
-/pkgs/test/haskell	@cdepillabout @sternenseemann
+/pkgs/development/compilers/ghc    @cdepillabout @sternenseemann @maralorn
+/pkgs/development/haskell-modules  @cdepillabout @sternenseemann @maralorn
+/pkgs/test/haskell                 @cdepillabout @sternenseemann @maralorn
 
 # Perl
 /pkgs/development/interpreters/perl @volth @stigtsp
