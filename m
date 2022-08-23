From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heroic: Repackage from source and wrap in FHS
Date: Tue, 23 Aug 2022 05:57:02 +0000
Message-ID: <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960/commits/1abe038db935f54db3669d705ebb3cd05a4651fd
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Instead of using the prebuilt AppImage, build from source and wrap with
  Electron from nixpkgs.

* Wrap in FHS user environment with buildFHSUserEnvBubblewrap.

* Correct meta.description to mention GOG support.

* Simplify meta attribute

* Update maintainers.
  Taking over sole maintainership from wolfanguakang.

* Use gogdl and legendary-gl from nixpkgs
---
 pkgs/games/heroic/default.nix   |    79 +-
 pkgs/games/heroic/fhsenv.nix    |   109 +
 pkgs/games/heroic/package.json  |   244 +
 pkgs/games/heroic/yarn.lock     | 11716 ++++++++++++++++++++++++++++
 pkgs/games/heroic/yarn.nix      | 12317 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |     6 +-
 6 files changed, 24446 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/games/heroic/fhsenv.nix
 create mode 100644 pkgs/games/heroic/package.json
 create mode 100644 pkgs/games/heroic/yarn.lock
 create mode 100644 pkgs/games/heroic/yarn.nix

[nixlore: this patch is 1145071 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
diff --git a/pkgs/games/heroic/package.json b/pkgs/games/heroic/package.json
diff --git a/pkgs/games/heroic/yarn.lock b/pkgs/games/heroic/yarn.lock
diff --git a/pkgs/games/heroic/yarn.nix b/pkgs/games/heroic/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1abe038db935f54db3669d705ebb3cd05a4651fd.patch
