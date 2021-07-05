From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: libsodium is required to build mroonga storage
Date: Mon, 05 Jul 2021 00:51:59 +0000
Message-ID: <129269.c873703790@nixpkgs.nixlore.dev>
In-Reply-To: <129269@nixpkgs.nixlore.dev>
References: <129269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129269#issuecomment-873703790
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129269` at a87a078d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unixODBCDrivers.mysql <https://gist.github.com/c5c7806fb92f833b9cc32ab084a24ae6>

  114 packages skipped due to time constraints:

- calligra
- diesel-cli
- digikam
- kmymoney
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- ...

  2 packages built successfully:

- automysqlbackup
- mariadb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129269` at a87a078d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unixODBCDrivers.mysql <https://gist.github.com/7ad9d5b560af86f7193c150fb67a0f59>

  113 packages skipped due to time constraints:

- calligra
- diesel-cli
- digikam
- kmymoney
- libsForQt5.akonadi (libsForQt515.akonadi ,plasma5Packages.akonadi)
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-contacts (libsForQt515.akonadi-contacts ,plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-mime (libsForQt515.akonadi-mime ,plasma5Packages.akonadi-mime)
- ...

  2 packages built successfully:

- automysqlbackup
- mariadb

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
