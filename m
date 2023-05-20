From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacegun: remove
Date: Sat, 20 May 2023 06:25:47 +0000
Message-ID: <232957.patch.c2bee25c96a4@nixpkgs.nixlore.dev>
In-Reply-To: <232957@nixpkgs.nixlore.dev>
References: <232957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232957/commits/c2bee25c96a492408cda209dd4145f4322f12a05
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

App has not been updated since 2019. It's been failing builds for one
release cycle at least.
---
 .../networking/cluster/spacegun/default.nix   |    33 -
 .../cluster/spacegun/generate-dependencies.sh |    17 -
 .../cluster/spacegun/node-composition.nix     |    17 -
 .../cluster/spacegun/node-packages.nix        | 10907 ----------------
 pkgs/top-level/aliases.nix                    |     1 +
 pkgs/top-level/all-packages.nix               |     2 -
 6 files changed, 1 insertion(+), 10976 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/node-composition.nix
 delete mode 100644 pkgs/applications/networking/cluster/spacegun/node-packages.nix

[nixlore: this patch is 411544 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh b/pkgs/applications/networking/cluster/spacegun/generate-dependencies.sh
diff --git a/pkgs/applications/networking/cluster/spacegun/node-composition.nix b/pkgs/applications/networking/cluster/spacegun/node-composition.nix
diff --git a/pkgs/applications/networking/cluster/spacegun/node-packages.nix b/pkgs/applications/networking/cluster/spacegun/node-packages.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c2bee25c96a492408cda209dd4145f4322f12a05.patch
