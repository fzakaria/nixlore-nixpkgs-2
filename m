From: "Camille M. (genesis)" <camillemondon@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] overleaf: 4.2 -> 5.1
Date: Sat, 18 Feb 2023 00:19:25 +0000
Message-ID: <216889.patch.eea12fedd7a3@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889/commits/eea12fedd7a388b994a34a59dcd623ad816c047f
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update script 2

update script 3

update script 4

update script 5
---
 pkgs/by-name/ov/overleaf/git-deps.json     |     67 +
 pkgs/by-name/ov/overleaf/package-lock.json | 150686 ++++++++++++------
 pkgs/by-name/ov/overleaf/package.nix       |     79 +-
 pkgs/by-name/ov/overleaf/patch-git-deps.py |    194 +
 pkgs/by-name/ov/overleaf/update.sh         |     23 +-
 5 files changed, 98890 insertions(+), 52159 deletions(-)
 create mode 100644 pkgs/by-name/ov/overleaf/git-deps.json
 create mode 100755 pkgs/by-name/ov/overleaf/patch-git-deps.py

[nixlore: this patch is 6952470 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ov/overleaf/git-deps.json b/pkgs/by-name/ov/overleaf/git-deps.json
diff --git a/pkgs/by-name/ov/overleaf/package-lock.json b/pkgs/by-name/ov/overleaf/package-lock.json
diff --git a/pkgs/by-name/ov/overleaf/package.nix b/pkgs/by-name/ov/overleaf/package.nix
diff --git a/pkgs/by-name/ov/overleaf/patch-git-deps.py b/pkgs/by-name/ov/overleaf/patch-git-deps.py
diff --git a/pkgs/by-name/ov/overleaf/update.sh b/pkgs/by-name/ov/overleaf/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/eea12fedd7a388b994a34a59dcd623ad816c047f.patch
