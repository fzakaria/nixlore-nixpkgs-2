From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 12:34:59 +0000
Message-ID: <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
In-Reply-To: <112898@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898/commits/0640c215635bfd1b2db82e781769799397e6e447
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Happy River <happyriver93@runbox.com>
Co-authored-by: Justin Humm <justin.humm@posteo.de>
Co-authored-by: Alyssa Ross <hi@alyssa.is>
Co-authored-by: adisbladis <adisbladis@gmail.com>
---
 pkgs/servers/mastodon/default.nix       |   112 +
 pkgs/servers/mastodon/gemset.nix        |  3006 ++++++
 pkgs/servers/mastodon/package.json      |   193 +
 pkgs/servers/mastodon/resolutions.patch |    67 +
 pkgs/servers/mastodon/source.nix        |    11 +
 pkgs/servers/mastodon/update.nix        |    21 +
 pkgs/servers/mastodon/update.sh         |   121 +
 pkgs/servers/mastodon/version.nix       |     1 +
 pkgs/servers/mastodon/version.patch     |     9 +
 pkgs/servers/mastodon/yarn.nix          | 12181 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |     2 +
 11 files changed, 15724 insertions(+)
 create mode 100644 pkgs/servers/mastodon/default.nix
 create mode 100644 pkgs/servers/mastodon/gemset.nix
 create mode 100644 pkgs/servers/mastodon/package.json
 create mode 100644 pkgs/servers/mastodon/resolutions.patch
 create mode 100644 pkgs/servers/mastodon/source.nix
 create mode 100644 pkgs/servers/mastodon/update.nix
 create mode 100755 pkgs/servers/mastodon/update.sh
 create mode 100644 pkgs/servers/mastodon/version.nix
 create mode 100644 pkgs/servers/mastodon/version.patch
 create mode 100644 pkgs/servers/mastodon/yarn.nix

[nixlore: this patch is 587317 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
diff --git a/pkgs/servers/mastodon/package.json b/pkgs/servers/mastodon/package.json
diff --git a/pkgs/servers/mastodon/resolutions.patch b/pkgs/servers/mastodon/resolutions.patch
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
diff --git a/pkgs/servers/mastodon/update.nix b/pkgs/servers/mastodon/update.nix
diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
diff --git a/pkgs/servers/mastodon/version.nix b/pkgs/servers/mastodon/version.nix
diff --git a/pkgs/servers/mastodon/version.patch b/pkgs/servers/mastodon/version.patch
diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0640c215635bfd1b2db82e781769799397e6e447.patch
