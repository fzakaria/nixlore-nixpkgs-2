From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] wp-cli: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:29:41 +0000
Message-ID: <232450.patch.aa828452512f@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/aa828452512f149fc04c98cf0834d9cc8cd13b07
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/build-composer-project.nix            |    2 +-
 pkgs/development/tools/wp-cli/composer.lock   | 6641 +++++++++++++++++
 pkgs/development/tools/wp-cli/default.nix     |   66 +-
 3 files changed, 6666 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/tools/wp-cli/composer.lock

[nixlore: this patch is 265007 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
diff --git a/pkgs/development/tools/wp-cli/composer.lock b/pkgs/development/tools/wp-cli/composer.lock
diff --git a/pkgs/development/tools/wp-cli/default.nix b/pkgs/development/tools/wp-cli/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/aa828452512f149fc04c98cf0834d9cc8cd13b07.patch
