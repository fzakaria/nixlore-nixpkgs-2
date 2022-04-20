From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] mastodon: build nodejs modules with fetchYarnDeps
Date: Wed, 20 Apr 2022 08:04:45 +0000
Message-ID: <169410.patch.2798497cb9e2@nixpkgs.nixlore.dev>
In-Reply-To: <169410@nixpkgs.nixlore.dev>
References: <169410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169410/commits/2798497cb9e26cac2354fbf516f8e7d76ccf618e
X-GitHub-Login: elken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 022df44793e8ac752dda9a81c5bba5d57d357a6b)
---
 pkgs/servers/mastodon/default.nix       |    67 +-
 pkgs/servers/mastodon/package.json      |   197 -
 pkgs/servers/mastodon/resolutions.patch |    68 -
 pkgs/servers/mastodon/source.nix        |     2 +-
 pkgs/servers/mastodon/update.sh         |    25 +-
 pkgs/servers/mastodon/version.patch     |     9 -
 pkgs/servers/mastodon/yarn.nix          | 12637 ----------------------
 7 files changed, 33 insertions(+), 12972 deletions(-)
 delete mode 100644 pkgs/servers/mastodon/package.json
 delete mode 100644 pkgs/servers/mastodon/resolutions.patch
 delete mode 100644 pkgs/servers/mastodon/version.patch
 delete mode 100644 pkgs/servers/mastodon/yarn.nix

[nixlore: this patch is 573989 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
diff --git a/pkgs/servers/mastodon/package.json b/pkgs/servers/mastodon/package.json
diff --git a/pkgs/servers/mastodon/resolutions.patch b/pkgs/servers/mastodon/resolutions.patch
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
diff --git a/pkgs/servers/mastodon/version.patch b/pkgs/servers/mastodon/version.patch
diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2798497cb9e26cac2354fbf516f8e7d76ccf618e.patch
