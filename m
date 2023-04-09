From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] phpPackages.phing: use `builbComposerProject` builder
Date: Sun, 09 Apr 2023 09:56:24 +0000
Message-ID: <225401.patch.71dca4ea6adc@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/71dca4ea6adc56beb664d771c61ea7d1cc0cfd6b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/phing/composer.lock          | 7403 +++++++++++++++++
 .../php-packages/phing/default.nix            |   37 +-
 2 files changed, 7417 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/php-packages/phing/composer.lock

[nixlore: this patch is 292277 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/php-packages/phing/composer.lock b/pkgs/development/php-packages/phing/composer.lock
diff --git a/pkgs/development/php-packages/phing/default.nix b/pkgs/development/php-packages/phing/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/71dca4ea6adc56beb664d771c61ea7d1cc0cfd6b.patch
