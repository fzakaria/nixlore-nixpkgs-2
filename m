From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] texlive: rename pkgs.nix to tlpdb.nix and generate it from Nixpkgs attribute
Date: Sun, 12 Mar 2023 21:04:03 +0000
Message-ID: <220896.patch.76e92ae984c6@nixpkgs.nixlore.dev>
In-Reply-To: <220896@nixpkgs.nixlore.dev>
References: <220896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220896/commits/76e92ae984c6d2e5d6fc45bc71ef85617fbdb16e
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/UPGRADING.md      |    27 +-
 .../tools/typesetting/tex/texlive/default.nix |    12 +-
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 40585 ----------------
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 40585 ++++++++++++++++
 4 files changed, 40613 insertions(+), 40596 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/texlive/pkgs.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/tlpdb.nix

[nixlore: this patch is 4069028 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/76e92ae984c6d2e5d6fc45bc71ef85617fbdb16e.patch
