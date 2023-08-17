From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] texlive: group fixed hashes into one attribute set per package
Date: Thu, 17 Aug 2023 19:55:10 +0000
Message-ID: <249803.patch.c2fc6a88935e@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/c2fc6a88935ea1fd79ac58acc308688c8523b05d
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    10 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  | 14193 +++++-----------
 .../tex/texlive/generate-fixed-hashes.nix     |    47 +-
 3 files changed, 4326 insertions(+), 9924 deletions(-)

[nixlore: this patch is 1470697 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c2fc6a88935ea1fd79ac58acc308688c8523b05d.patch
