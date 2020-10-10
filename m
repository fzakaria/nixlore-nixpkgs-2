From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] texlive: 2019 -> 2020
Date: Sat, 10 Oct 2020 03:19:54 +0000
Message-ID: <100121.patch.10438ba4faae@nixpkgs.nixlore.dev>
In-Reply-To: <100121@nixpkgs.nixlore.dev>
References: <100121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100121/commits/10438ba4faae395de29364c4ed87db045aab489c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also change default package version from texlive year to a
revision. The problem with using texlive year is that it will change
on each of our update even if the package itself was not updated. The
texlive SVN revision number should not change unless the package is
updated. This will allow to share more store paths between different
texlive versions.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix    |  110 +-
 .../tools/typesetting/tex/texlive/default.nix |   35 +-
 .../typesetting/tex/texlive/fixedHashes.nix   | 5508 ++++++-----
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 8585 +++++++++--------
 4 files changed, 7657 insertions(+), 6581 deletions(-)

[nixlore: this patch is 1464464 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/10438ba4faae395de29364c4ed87db045aab489c.patch
