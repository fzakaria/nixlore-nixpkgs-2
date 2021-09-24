From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: remove broken symlink
Date: Fri, 24 Sep 2021 01:58:18 +0000
Message-ID: <139259.c926285938@nixpkgs.nixlore.dev>
In-Reply-To: <139259@nixpkgs.nixlore.dev>
References: <139259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139259#issuecomment-926285938
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139259` at 4d440e90 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unixODBCDrivers.mysql <https://gist.github.com/8d8b59e5aa065b6808407fad08d7f1de>

  120 packages skipped due to time constraints:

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

Result of `nixpkgs-review pr 139259` at 4d440e90 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- unixODBCDrivers.mysql <https://gist.github.com/263ea6d305623c292dddd85eac386424>

  122 packages skipped due to time constraints:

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
