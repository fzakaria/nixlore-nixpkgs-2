From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: use lists instead of sets to represent dependencies
Date: Sun, 19 Feb 2023 21:27:54 +0000
Message-ID: <217230.patch.6a963fcfdb6a@nixpkgs.nixlore.dev>
In-Reply-To: <217230@nixpkgs.nixlore.dev>
References: <217230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217230/commits/6a963fcfdb6aa6e8bca7c86ad66ea8994b5cf493
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/combine.nix |     2 +-
 .../tools/typesetting/tex/texlive/default.nix |    27 +-
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 11778 ++++++++--------
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |     8 +-
 4 files changed, 6220 insertions(+), 5595 deletions(-)

[nixlore: this patch is 447562 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed

The whole patch: https://github.com/NixOS/nixpkgs/commit/6a963fcfdb6aa6e8bca7c86ad66ea8994b5cf493.patch
