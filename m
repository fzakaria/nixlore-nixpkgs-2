From: "Andreas Borgstad" <aborgstad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autobrr: add package/module/test for the application autobrr
Date: Thu, 22 Jun 2023 05:18:58 +0000
Message-ID: <239107.patch.ec819ab58ac9@nixpkgs.nixlore.dev>
In-Reply-To: <239107@nixpkgs.nixlore.dev>
References: <239107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239107/commits/ec819ab58ac9e56ac32e0d4cd9052bbf2a76565e
X-GitHub-Login: borgstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |    6 +
 .../manual/release-notes/rl-2311.section.md   |    3 +
 nixos/modules/misc/ids.nix                    |    3 +-
 nixos/modules/module-list.nix                 |    1 +
 nixos/modules/services/misc/autobrr.nix       |  106 +
 nixos/tests/all-tests.nix                     |    1 +
 nixos/tests/autobrr.nix                       |   16 +
 pkgs/servers/autobrr/default.nix              |   64 +
 pkgs/servers/autobrr/package-lock.json        | 7658 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    4 +-
 10 files changed, 7860 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/misc/autobrr.nix
 create mode 100644 nixos/tests/autobrr.nix
 create mode 100644 pkgs/servers/autobrr/default.nix
 create mode 100644 pkgs/servers/autobrr/package-lock.json

[nixlore: this patch is 315821 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/autobrr.nix b/nixos/tests/autobrr.nix
diff --git a/pkgs/servers/autobrr/default.nix b/pkgs/servers/autobrr/default.nix
diff --git a/pkgs/servers/autobrr/package-lock.json b/pkgs/servers/autobrr/package-lock.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ec819ab58ac9e56ac32e0d4cd9052bbf2a76565e.patch
