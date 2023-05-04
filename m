From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] phpPackages.phing: use `builbComposerProject` builder
Date: Thu, 04 May 2023 20:51:31 +0000
Message-ID: <229969.patch.60a9773b3072@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/60a9773b307294d5f1ba2cd8565085d47a21be04
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phing/composer.lock          | 8296 +++++++++++++++++
 .../php-packages/phing/default.nix            |   37 +-
 2 files changed, 8310 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/php-packages/phing/composer.lock

[nixlore: this patch is 327234 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/php-packages/phing/composer.lock b/pkgs/development/php-packages/phing/composer.lock
diff --git a/pkgs/development/php-packages/phing/default.nix b/pkgs/development/php-packages/phing/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/60a9773b307294d5f1ba2cd8565085d47a21be04.patch
