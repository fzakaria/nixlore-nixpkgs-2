From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Thu, 10 Nov 2022 16:49:38 +0000
Message-ID: <200554.patch.8819f6338b66@nixpkgs.nixlore.dev>
In-Reply-To: <200554@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554/commits/8819f6338b662593674849998db2a85b13b80801
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/open-stage-control/default.nix      |    44 +-
 .../open-stage-control/node-composition.nix   |    17 -
 .../open-stage-control/node-packages.nix      |  9220 --------
 .../package-lock.json.patch                   | 18247 ++++++++++++++++
 .../audio/open-stage-control/update.sh        |    66 +-
 pkgs/top-level/all-packages.nix               |     5 +-
 6 files changed, 18324 insertions(+), 9275 deletions(-)
 delete mode 100644 pkgs/applications/audio/open-stage-control/node-composition.nix
 delete mode 100644 pkgs/applications/audio/open-stage-control/node-packages.nix
 create mode 100644 pkgs/applications/audio/open-stage-control/package-lock.json.patch

[nixlore: this patch is 1172503 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
diff --git a/pkgs/applications/audio/open-stage-control/node-composition.nix b/pkgs/applications/audio/open-stage-control/node-composition.nix
diff --git a/pkgs/applications/audio/open-stage-control/node-packages.nix b/pkgs/applications/audio/open-stage-control/node-packages.nix
diff --git a/pkgs/applications/audio/open-stage-control/package-lock.json.patch b/pkgs/applications/audio/open-stage-control/package-lock.json.patch
diff --git a/pkgs/applications/audio/open-stage-control/update.sh b/pkgs/applications/audio/open-stage-control/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8819f6338b662593674849998db2a85b13b80801.patch
