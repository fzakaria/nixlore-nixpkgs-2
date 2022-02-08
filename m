From: "Shanoa Ice" <25174488+shanoaice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] v2raya: init at unstable-2022-02-06
Date: Tue, 08 Feb 2022 06:23:47 +0000
Message-ID: <158554.patch.105528cfad1e@nixpkgs.nixlore.dev>
In-Reply-To: <158554@nixpkgs.nixlore.dev>
References: <158554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158554/commits/105528cfad1e08a33ef9976f913bf7083412e16f
X-GitHub-Login: shanoaice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix(build): use buildGoModule instead of buildGo117Module

fix(license): use agpl3Only instead of agpl3

fix(deps): import buildGoModule
---
 pkgs/tools/networking/v2raya/default.nix  |    60 +
 pkgs/tools/networking/v2raya/package.json |    50 +
 pkgs/tools/networking/v2raya/yarn.lock    |  9359 ++++++++++++++++++
 pkgs/tools/networking/v2raya/yarn.nix     | 10069 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |     2 +
 5 files changed, 19540 insertions(+)
 create mode 100644 pkgs/tools/networking/v2raya/default.nix
 create mode 100644 pkgs/tools/networking/v2raya/package.json
 create mode 100644 pkgs/tools/networking/v2raya/yarn.lock
 create mode 100644 pkgs/tools/networking/v2raya/yarn.nix

[nixlore: this patch is 871126 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
diff --git a/pkgs/tools/networking/v2raya/package.json b/pkgs/tools/networking/v2raya/package.json
diff --git a/pkgs/tools/networking/v2raya/yarn.lock b/pkgs/tools/networking/v2raya/yarn.lock
diff --git a/pkgs/tools/networking/v2raya/yarn.nix b/pkgs/tools/networking/v2raya/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/105528cfad1e08a33ef9976f913bf7083412e16f.patch
