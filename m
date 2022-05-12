From: "Ashley Chiara" <ashley@kira64.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yuzu-{ea,mainline}: {2690,992} -> {2725,1014}
Date: Thu, 12 May 2022 19:30:07 +0000
Message-ID: <172743.patch.59a91ce15378@nixpkgs.nixlore.dev>
In-Reply-To: <172743@nixpkgs.nixlore.dev>
References: <172743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172743/commits/59a91ce153787a8bcff06fb877b93a7779257309
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace non-free CC BY-ND 3.0 icons with free ones

remove compat-list.json and pull from internet archive instead
---
 .../emulators/yuzu/compatibility-list.json    |    1 -
 pkgs/applications/emulators/yuzu/default.nix  |   17 +-
 pkgs/applications/emulators/yuzu/generic.nix  |   11 +-
 pkgs/applications/emulators/yuzu/update.sh    |   18 -
 .../emulators/yuzu/yuzu-free-icons.patch      | 1183 +++++++++++++++++
 5 files changed, 1203 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/emulators/yuzu/compatibility-list.json
 create mode 100644 pkgs/applications/emulators/yuzu/yuzu-free-icons.patch

[nixlore: this patch is 1380490 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/emulators/yuzu/compatibility-list.json b/pkgs/applications/emulators/yuzu/compatibility-list.json
diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
diff --git a/pkgs/applications/emulators/yuzu/update.sh b/pkgs/applications/emulators/yuzu/update.sh
diff --git a/pkgs/applications/emulators/yuzu/yuzu-free-icons.patch b/pkgs/applications/emulators/yuzu/yuzu-free-icons.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/59a91ce153787a8bcff06fb877b93a7779257309.patch
