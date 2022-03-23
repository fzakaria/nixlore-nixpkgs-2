From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Wed, 23 Mar 2022 16:46:18 +0000
Message-ID: <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
In-Reply-To: <165472@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472/commits/51a498e719373a3761dad843a6060da738b14ed5
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/base.nix     |  86 ----------
 .../emulators/yuzu/compatibility-list.json    |   1 +
 pkgs/applications/emulators/yuzu/default.nix  |  32 ++--
 pkgs/applications/emulators/yuzu/generic.nix  | 157 ++++++++++++++++++
 pkgs/applications/emulators/yuzu/update.sh    | 102 ++++++++++++
 pkgs/top-level/all-packages.nix               |   7 +-
 6 files changed, 285 insertions(+), 100 deletions(-)
 delete mode 100644 pkgs/applications/emulators/yuzu/base.nix
 create mode 100644 pkgs/applications/emulators/yuzu/compatibility-list.json
 create mode 100644 pkgs/applications/emulators/yuzu/generic.nix
 create mode 100755 pkgs/applications/emulators/yuzu/update.sh

[nixlore: this patch is 1268614 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/emulators/yuzu/base.nix b/pkgs/applications/emulators/yuzu/base.nix
diff --git a/pkgs/applications/emulators/yuzu/compatibility-list.json b/pkgs/applications/emulators/yuzu/compatibility-list.json
diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
diff --git a/pkgs/applications/emulators/yuzu/update.sh b/pkgs/applications/emulators/yuzu/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/51a498e719373a3761dad843a6060da738b14ed5.patch
