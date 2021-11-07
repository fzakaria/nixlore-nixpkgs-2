From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] plausible: use yarnSetupHook
Date: Sun, 07 Nov 2021 19:58:13 +0000
Message-ID: <145004.patch.71293a3daa25@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/71293a3daa25bb71f563ce532ed423ac5210558d
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also changed update script to use `yarn import`.
This removes the need to create a modified package.json.
---
 pkgs/servers/web-apps/plausible/default.nix  |   35 +-
 pkgs/servers/web-apps/plausible/package.json |   68 -
 pkgs/servers/web-apps/plausible/update.sh    |   11 +-
 pkgs/servers/web-apps/plausible/yarn.lock    | 3081 +++++++++---------
 pkgs/servers/web-apps/plausible/yarn.nix     | 2600 ++++++++-------
 5 files changed, 2855 insertions(+), 2940 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/plausible/package.json

[nixlore: this patch is 475425 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
diff --git a/pkgs/servers/web-apps/plausible/package.json b/pkgs/servers/web-apps/plausible/package.json
diff --git a/pkgs/servers/web-apps/plausible/update.sh b/pkgs/servers/web-apps/plausible/update.sh
diff --git a/pkgs/servers/web-apps/plausible/yarn.lock b/pkgs/servers/web-apps/plausible/yarn.lock
diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/71293a3daa25bb71f563ce532ed423ac5210558d.patch
