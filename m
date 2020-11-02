From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood: init at 3.1.0
Date: Mon, 02 Nov 2020 23:38:31 +0000
Message-ID: <102552.patch.4440ec391994@nixpkgs.nixlore.dev>
In-Reply-To: <102552@nixpkgs.nixlore.dev>
References: <102552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102552/commits/4440ec391994b5c1a83c87993f33df4fffd85baf
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/flood/default.nix |   17 +
 .../networking/flood/generate-dependencies.sh |    8 +
 .../networking/flood/node-composition.nix     |   17 +
 .../networking/flood/node-env.nix             |  542 +
 .../networking/flood/node-packages.nix        | 9109 +++++++++++++++++
 .../networking/flood/package.json             |    3 +
 pkgs/top-level/all-packages.nix               |    2 +
 7 files changed, 9698 insertions(+)
 create mode 100644 pkgs/applications/networking/flood/default.nix
 create mode 100755 pkgs/applications/networking/flood/generate-dependencies.sh
 create mode 100644 pkgs/applications/networking/flood/node-composition.nix
 create mode 100644 pkgs/applications/networking/flood/node-env.nix
 create mode 100644 pkgs/applications/networking/flood/node-packages.nix
 create mode 100644 pkgs/applications/networking/flood/package.json

[nixlore: this patch is 380283 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/flood/default.nix b/pkgs/applications/networking/flood/default.nix
diff --git a/pkgs/applications/networking/flood/generate-dependencies.sh b/pkgs/applications/networking/flood/generate-dependencies.sh
diff --git a/pkgs/applications/networking/flood/node-composition.nix b/pkgs/applications/networking/flood/node-composition.nix
diff --git a/pkgs/applications/networking/flood/node-env.nix b/pkgs/applications/networking/flood/node-env.nix
diff --git a/pkgs/applications/networking/flood/node-packages.nix b/pkgs/applications/networking/flood/node-packages.nix
diff --git a/pkgs/applications/networking/flood/package.json b/pkgs/applications/networking/flood/package.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4440ec391994b5c1a83c87993f33df4fffd85baf.patch
