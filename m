From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] phpPackages.phing: use `builbComposerProject` builder
Date: Wed, 17 May 2023 15:29:47 +0000
Message-ID: <232450.patch.0dff962c1eea@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/0dff962c1eeaa95f2a163d1ae896ed2f786293be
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/0dff962c1eeaa95f2a163d1ae896ed2f786293be.patch
