From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive: group fixed hashes into one attribute set per package
Date: Sun, 06 Aug 2023 17:42:53 +0000
Message-ID: <247550.patch.b51886833409@nixpkgs.nixlore.dev>
In-Reply-To: <247550@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550/commits/b518868334095f4e7a8b331443545d427836407a
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    10 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  | 14139 +++++-----------
 .../tex/texlive/generate-fixed-hashes.nix     |    47 +-
 3 files changed, 4273 insertions(+), 9923 deletions(-)

[nixlore: this patch is 1469130 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/generate-fixed-hashes.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b518868334095f4e7a8b331443545d427836407a.patch
