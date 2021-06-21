From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] Revert "php/generic: Allow to extend PHP_INI_SCAN_DIR"
Date: Mon, 21 Jun 2021 15:24:30 +0000
Message-ID: <127679.c865123826@nixpkgs.nixlore.dev>
In-Reply-To: <127679@nixpkgs.nixlore.dev>
References: <127679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127679#issuecomment-865123826
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127679` at 65a1707f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  1 package failed to build:

- libsForQt512.kcachegrind <https://gist.github.com/59e3b074046a8750349676b007bb05e4>

  21 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- engelsystem
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- php80
- qcachegrind
- unit
- wp-cli
- yle-dl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/interpreters/php/generic.nix:263:23:
```
    |
263 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
    |                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127679` at 65a1707f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hhvm <https://gist.github.com/999727cd45c578d0505f3005944200e4>

  1 package skipped due to time constraints:

- libsForQt512.kcachegrind

  60 packages built successfully:

- adminer
- php (apacheHttpdPackages.php ,php74)
- arcanist
- bookstack
- drush
- engelsystem
- icingaweb2
- libsForQt5.kcachegrind (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind
- lsp-plugins
- matomo
- matomo-beta
- nagios
- nextcloud-news-updater
- phoronix-test-suite
- php73
- php73Packages.box
- php73Packages.composer
- php73Packages.composer1
- php73Packages.deployer
- php73Packages.php-cs-fixer
- php73Packages.php-parallel-lint
- php73Packages.phpcbf
- php73Packages.phpcs
- php73Packages.phpmd
- php73Packages.phpstan
- php73Packages.psalm
- php73Packages.psysh
- php74Packages.box
- php74Packages.composer
- php74Packages.composer1
- php74Packages.deployer
- php74Packages.php-cs-fixer
- php74Packages.php-parallel-lint
- php74Packages.phpcbf
- php74Packages.phpcs
- php74Packages.phpmd
- php74Packages.phpstan
- php74Packages.psalm
- php74Packages.psysh
- php80
- php80Packages.box
- php80Packages.composer
- php80Packages.composer1
- php80Packages.deployer
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- pulseeffects-legacy
- pulseeffects-pw
- qcachegrind
- rss-bridge-cli
- unit
- wp-cli
- yle-dl

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/interpreters/php/generic.nix:263:23:
```
    |
263 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
    |                       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
