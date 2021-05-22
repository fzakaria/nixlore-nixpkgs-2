From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] plausible: init at 1.3.0
Date: Sat, 22 May 2021 18:24:14 +0000
Message-ID: <124055.patch.34041e4519c0@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055/commits/34041e4519c0e180583e7e769ffcba315813690c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |    1 +
 nixos/modules/services/web-apps/plausible.nix |  270 +
 nixos/modules/services/web-apps/plausible.xml |   51 +
 nixos/tests/all-tests.nix                     |    1 +
 nixos/tests/plausible.nix                     |   46 +
 pkgs/servers/web-apps/plausible/default.nix   |   85 +
 pkgs/servers/web-apps/plausible/package.json  |   57 +
 pkgs/servers/web-apps/plausible/update.sh     |   68 +
 pkgs/servers/web-apps/plausible/yarn.lock     | 7732 +++++++++++++++
 pkgs/servers/web-apps/plausible/yarn.nix      | 8278 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 11 files changed, 16591 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/plausible.nix
 create mode 100644 nixos/modules/services/web-apps/plausible.xml
 create mode 100644 nixos/tests/plausible.nix
 create mode 100644 pkgs/servers/web-apps/plausible/default.nix
 create mode 100644 pkgs/servers/web-apps/plausible/package.json
 create mode 100755 pkgs/servers/web-apps/plausible/update.sh
 create mode 100644 pkgs/servers/web-apps/plausible/yarn.lock
 create mode 100644 pkgs/servers/web-apps/plausible/yarn.nix

[nixlore: this patch is 713261 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
diff --git a/nixos/modules/services/web-apps/plausible.xml b/nixos/modules/services/web-apps/plausible.xml
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/plausible.nix b/nixos/tests/plausible.nix
diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
diff --git a/pkgs/servers/web-apps/plausible/yarn.lock b/pkgs/servers/web-apps/plausible/yarn.lock
diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/34041e4519c0e180583e7e769ffcba315813690c.patch
