From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gitlab: use fetchYarnDeps
Date: Wed, 06 Oct 2021 02:57:50 +0000
Message-ID: <140701.patch.f40ff0c16144@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701/commits/f40ff0c161440959ea31ca1a93b5bda87f1a027c
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/data.json       |     1 +
 .../version-management/gitlab/default.nix     |     7 +-
 .../version-management/gitlab/update.py       |    31 +-
 .../version-management/gitlab/yarnPkgs.nix    | 13765 ----------------
 4 files changed, 15 insertions(+), 13789 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitlab/yarnPkgs.nix

[nixlore: this patch is 547590 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
diff --git a/pkgs/applications/version-management/gitlab/yarnPkgs.nix b/pkgs/applications/version-management/gitlab/yarnPkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f40ff0c161440959ea31ca1a93b5bda87f1a027c.patch
