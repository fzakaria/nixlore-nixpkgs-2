From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: build native modules
Date: Sat, 29 May 2021 22:50:54 +0000
Message-ID: <124907.patch.297cd8aaf845@nixpkgs.nixlore.dev>
In-Reply-To: <124907@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907/commits/297cd8aaf84508f5d9f2cb145462fe6ed211921a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #87752
---
 .../element/element-desktop-package.json      |    4 +-
 .../element/element-desktop-yarn.lock         | 6547 +++++++++++++++++
 .../element/element-desktop-yarndeps.nix      |  472 ++
 .../element/element-desktop.nix               |   66 +-
 .../element/update-element-desktop.sh         |   34 +-
 pkgs/top-level/all-packages.nix               |    4 +-
 6 files changed, 7119 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/element/element-desktop-yarn.lock

[nixlore: this patch is 311715 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarn.lock b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarn.lock
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop-yarndeps.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh b/pkgs/applications/networking/instant-messengers/element/update-element-desktop.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/297cd8aaf84508f5d9f2cb145462fe6ed211921a.patch
