From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.ncurses: remove comment from broken.yaml
Date: Sat, 04 Dec 2021 20:00:13 +0000
Message-ID: <148629.patch.25f072d36897@nixpkgs.nixlore.dev>
In-Reply-To: <148629@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629/commits/25f072d3689709ae619990c192e3762fbe1a4ab3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index eaa33177a4e5..d2f64dbbbaa0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3316,8 +3316,6 @@ broken-packages:
   - NaturalSort
   - naver-translate
   - nbt
-  # ncurses was not updated since 2016, needs a port to ncurses-6.3
-  # upstream: https://github.com/NixOS/nixpkgs/pull/148629
   - ncurses
   - neat
   - needle
