From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] Merge pull request #191769 from osama-re/melpa-fetchers-v2
Date: Fri, 14 Oct 2022 17:04:09 +0000
Message-ID: <196019.patch.7497d607eac3@nixpkgs.nixlore.dev>
In-Reply-To: <196019@nixpkgs.nixlore.dev>
References: <196019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196019/commits/7497d607eac33e6d614dbdc49b4ef828e38c3795
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emacs: fix emacs packages with new fetchers
---
 .../emacs/elisp-packages/libgenerated.nix     |    12 +
 .../elisp-packages/recipes-archive-melpa.json | 18435 +++++++++-------
 .../emacs/elisp-packages/update-melpa.el      |     4 +-
 pkgs/build-support/emacs/melpa.nix            |    23 +-
 .../emacs/package-build-dont-use-mtime.patch  |    40 +
 5 files changed, 10376 insertions(+), 8138 deletions(-)
 create mode 100644 pkgs/build-support/emacs/package-build-dont-use-mtime.patch

[nixlore: this patch is 1143114 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el b/pkgs/applications/editors/emacs/elisp-packages/update-melpa.el
diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
diff --git a/pkgs/build-support/emacs/package-build-dont-use-mtime.patch b/pkgs/build-support/emacs/package-build-dont-use-mtime.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/7497d607eac33e6d614dbdc49b4ef828e38c3795.patch
