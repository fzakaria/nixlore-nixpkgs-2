From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] ue5: init at 5.0.1
Date: Tue, 26 Apr 2022 16:27:51 +0000
Message-ID: <170443.patch.934fb44e2088@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/934fb44e2088faf03d2c545a2d64ecf10b4a7ef7
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |     6 +
 pkgs/games/ue5/SetupDotnet.sh            |    25 +
 pkgs/games/ue5/cdn-deps.nix              | 22900 +++++++++++++++++++++
 pkgs/games/ue5/default.nix               |    95 +
 pkgs/games/ue5/fhs/chrootenv/chrootenv.c |   169 +
 pkgs/games/ue5/fhs/chrootenv/default.nix |    16 +
 pkgs/games/ue5/fhs/chrootenv/meson.build |     5 +
 pkgs/games/ue5/fhs/default.nix           |    49 +
 pkgs/games/ue5/fhs/env.nix               |   213 +
 pkgs/games/ue5/fhsenv.nix                |    26 +
 pkgs/games/ue5/nuget-deps.nix            |    92 +
 pkgs/games/ue5/os-release                |     2 +
 pkgs/top-level/all-packages.nix          |     2 +
 13 files changed, 23600 insertions(+)
 create mode 100755 pkgs/games/ue5/SetupDotnet.sh
 create mode 100644 pkgs/games/ue5/cdn-deps.nix
 create mode 100644 pkgs/games/ue5/default.nix
 create mode 100644 pkgs/games/ue5/fhs/chrootenv/chrootenv.c
 create mode 100644 pkgs/games/ue5/fhs/chrootenv/default.nix
 create mode 100644 pkgs/games/ue5/fhs/chrootenv/meson.build
 create mode 100644 pkgs/games/ue5/fhs/default.nix
 create mode 100644 pkgs/games/ue5/fhs/env.nix
 create mode 100644 pkgs/games/ue5/fhsenv.nix
 create mode 100644 pkgs/games/ue5/nuget-deps.nix
 create mode 100644 pkgs/games/ue5/os-release

[nixlore: this patch is 1549288 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
diff --git a/pkgs/games/ue5/SetupDotnet.sh b/pkgs/games/ue5/SetupDotnet.sh
diff --git a/pkgs/games/ue5/cdn-deps.nix b/pkgs/games/ue5/cdn-deps.nix
diff --git a/pkgs/games/ue5/default.nix b/pkgs/games/ue5/default.nix
diff --git a/pkgs/games/ue5/fhs/chrootenv/chrootenv.c b/pkgs/games/ue5/fhs/chrootenv/chrootenv.c
diff --git a/pkgs/games/ue5/fhs/chrootenv/default.nix b/pkgs/games/ue5/fhs/chrootenv/default.nix
diff --git a/pkgs/games/ue5/fhs/chrootenv/meson.build b/pkgs/games/ue5/fhs/chrootenv/meson.build
diff --git a/pkgs/games/ue5/fhs/default.nix b/pkgs/games/ue5/fhs/default.nix
diff --git a/pkgs/games/ue5/fhs/env.nix b/pkgs/games/ue5/fhs/env.nix
diff --git a/pkgs/games/ue5/fhsenv.nix b/pkgs/games/ue5/fhsenv.nix
diff --git a/pkgs/games/ue5/nuget-deps.nix b/pkgs/games/ue5/nuget-deps.nix
diff --git a/pkgs/games/ue5/os-release b/pkgs/games/ue5/os-release
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/934fb44e2088faf03d2c545a2d64ecf10b4a7ef7.patch
