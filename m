From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: merge the neovim lines as they are not additive
Date: Mon, 24 May 2021 14:48:56 +0000
Message-ID: <124266.patch.fb1d3d68dba7@nixpkgs.nixlore.dev>
In-Reply-To: <124266@nixpkgs.nixlore.dev>
References: <124266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124266/commits/fb1d3d68dba7d12e5e047cfaac9dfb3f3eeb57e2
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CODEOWNERS files always take that *last* match for a specific match.
Having two lines for the same path will only ever result in the last
line being used. The intention here was that both of these individuals
are owners of the neovim space and not just one.
---
 .github/CODEOWNERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 256abac7b413..a5afb86e6fd7 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -179,8 +179,7 @@
 /pkgs/top-level/emacs-packages.nix     @adisbladis
 
 # Neovim
-/pkgs/applications/editors/neovim      @jonringer
-/pkgs/applications/editors/neovim      @teto
+/pkgs/applications/editors/neovim      @jonringer @teto
 
 # VimPlugins
 /pkgs/misc/vim-plugins         @jonringer @softinio
