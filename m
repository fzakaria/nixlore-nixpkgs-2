From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zinc: init at version 0.3.5
Date: Fri, 25 Nov 2022 02:23:50 +0000
Message-ID: <202764.patch.0ead0cb1dea0@nixpkgs.nixlore.dev>
In-Reply-To: <202764@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764/commits/0ead0cb1dea0b8f4a1c1515eeb8b78eef6dc7426
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds package and NixOS module for ZincSearch
(https://github.com/zinclabs/zinc)
---
 maintainers/maintainer-list.nix               |     6 +
 nixos/modules/module-list.nix                 |     1 +
 nixos/modules/services/search/zinc.nix        |   110 +
 nixos/tests/all-tests.nix                     |     1 +
 nixos/tests/zinc.nix                          |    22 +
 pkgs/servers/search/zinc/default.nix          |    70 +
 pkgs/servers/search/zinc/web/default.nix      |    17 +
 pkgs/servers/search/zinc/web/node-env.nix     |   686 +
 .../servers/search/zinc/web/node-packages.nix |  8994 ++++++++
 .../servers/search/zinc/web/package-lock.json | 18969 ++++++++++++++++
 pkgs/servers/search/zinc/web/package.json     |    64 +
 pkgs/top-level/all-packages.nix               |     2 +
 12 files changed, 28942 insertions(+)
 create mode 100644 nixos/modules/services/search/zinc.nix
 create mode 100644 nixos/tests/zinc.nix
 create mode 100644 pkgs/servers/search/zinc/default.nix
 create mode 100644 pkgs/servers/search/zinc/web/default.nix
 create mode 100644 pkgs/servers/search/zinc/web/node-env.nix
 create mode 100644 pkgs/servers/search/zinc/web/node-packages.nix
 create mode 100644 pkgs/servers/search/zinc/web/package-lock.json
 create mode 100644 pkgs/servers/search/zinc/web/package.json

[nixlore: this patch is 1134567 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/search/zinc.nix b/nixos/modules/services/search/zinc.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/zinc.nix b/nixos/tests/zinc.nix
diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
diff --git a/pkgs/servers/search/zinc/web/default.nix b/pkgs/servers/search/zinc/web/default.nix
diff --git a/pkgs/servers/search/zinc/web/node-env.nix b/pkgs/servers/search/zinc/web/node-env.nix
diff --git a/pkgs/servers/search/zinc/web/node-packages.nix b/pkgs/servers/search/zinc/web/node-packages.nix
diff --git a/pkgs/servers/search/zinc/web/package-lock.json b/pkgs/servers/search/zinc/web/package-lock.json
diff --git a/pkgs/servers/search/zinc/web/package.json b/pkgs/servers/search/zinc/web/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0ead0cb1dea0b8f4a1c1515eeb8b78eef6dc7426.patch
