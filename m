From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive: generate "fixed-hashes.nix" from Nix expression
Date: Sat, 25 Mar 2023 17:13:42 +0000
Message-ID: <223104.patch.3e210b282fa4@nixpkgs.nixlore.dev>
In-Reply-To: <223104@nixpkgs.nixlore.dev>
References: <223104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223104/commits/3e210b282fa40ca56678d8d616d77fd39e22f486
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/UPGRADING.md      |   39 +-
 .../tools/typesetting/tex/texlive/default.nix |   27 +-
 .../typesetting/tex/texlive/fixHashes.awk     |   24 -
 .../typesetting/tex/texlive/fixed-hashes.nix  | 9897 +++++++++++++++++
 .../typesetting/tex/texlive/fixedHashes.nix   | 9897 -----------------
 .../tex/texlive/generate-fixed-hashes.nix     |   41 +
 6 files changed, 9983 insertions(+), 9942 deletions(-)
 delete mode 100755 pkgs/tools/typesetting/tex/texlive/fixHashes.awk
 create mode 100644 pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
 delete mode 100644 pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix

[nixlore: this patch is 1556328 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixHashes.awk b/pkgs/tools/typesetting/tex/texlive/fixHashes.awk
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3e210b282fa40ca56678d8d616d77fd39e22f486.patch
