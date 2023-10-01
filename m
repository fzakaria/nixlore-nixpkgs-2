From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: use `fetchgit`
Date: Sun, 01 Oct 2023 05:54:26 +0000
Message-ID: <258281.c1741969340@nixpkgs.nixlore.dev>
In-Reply-To: <258281@nixpkgs.nixlore.dev>
References: <258281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258281#issuecomment-1741969340
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be worth to leave a comment in the code as well if why fetchgit is used
rather than fethFromGitHub

On Sun, 1 Oct 2023, 00:02 Jenny, ***@***.***> wrote:

> Result of nixpkgs-review pr 258281 run on x86_64-linux 1
> <https://github.com/Mic92/nixpkgs-review>
> 2 packages failed to build:
>
>    - php82Packages.php-parallel-lint
>    - php83Packages.php-parallel-lint
>
> 23 packages built:
>
>    - adminer
>    - bookstack
>    - pdepend
>    - php81Packages.box
>    - php81Packages.castor
>    - php81Packages.composer
>    - php81Packages.php-parallel-lint
>    - php81Packages.psysh
>    - php82Packages.box
>    - php82Packages.castor
>    - php82Packages.composer
>    - php82Packages.psysh
>    - php83Packages.box
>    - php83Packages.castor
>    - php83Packages.composer
>    - php83Packages.psysh
>    - phpactor
>    - phpdocumentor
>    - pixelfed
>    - platformsh
>    - robo
>    - snipe-it
>    - vimPlugins.phpactor
>
> Two packages fail to build, but that does not look like a composer problem:
>
> error: builder for '/nix/store/24837mgbrxkdqzx79m40pc8ya5fd1pp9-php-php-parallel-lint-1.3.2.drv' failed with exit code 1;       last 10 log lines:       >   Error Output:       >   ================       >   Failed loading /nix/store/kz8ahpqyvz7cyj52kz417g65bkz3rqjh-php-opcache-8.1.       >   24/lib/php/extensions/opcache.so:  /nix/store/kz8ahpqyvz7cyj52kz417g65bkz3r       >   qjh-php-opcache-8.1.24/lib/php/extensions/opcache.so: undefined symbol: zen       >   d_build_delayed_early_binding_list       >       >       > compile [--debug] [--no-parallel] [--no-restart] [--dev] [--no-config] [--with-docker] [--composer-bin COMPOSER-BIN] [--allow-composer-check-failure] [-c|--config CONFIG] [-d|--working-dir WORKING-DIR]       >       For full logs, run 'nix log /nix/store/24837mgbrxkdqzx79m40pc8ya5fd1pp9-php-php-parallel-lint-1.3.2.drv'.error: builder for '/nix/store/66l7q0j6zvv8n4jky49nhzvbacczp80b-php-php-parallel-lint-1.3.2.drv' failed with exit code 1;       last 10 log lines:       >   Error Output:       >   ================       >   Failed loading /nix/store/kz8ahpqyvz7cyj52kz417g65bkz3rqjh-php-opcache-8.1.       >   24/lib/php/extensions/opcache.so:  /nix/store/kz8ahpqyvz7cyj52kz417g65bkz3r       >   qjh-php-opcache-8.1.24/lib/php/extensions/opcache.so: undefined symbol: zen       >   d_build_delayed_early_binding_list       >       >       > compile [--debug] [--no-parallel] [--no-restart] [--dev] [--no-config] [--with-docker] [--composer-bin COMPOSER-BIN] [--allow-composer-check-failure] [-c|--config CONFIG] [-d|--working-dir WORKING-DIR]       >       For full logs, run 'nix log /nix/store/66l7q0j6zvv8n4jky49nhzvbacczp80b-php-php-parallel-lint-1.3.2.drv'.error: 2 dependencies of derivation '/nix/store/vm72zp3djc13zzynjh7bb955psnl4p2w-review-shell.drv' failed to build
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/258281#issuecomment-1741868934>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADQZETVG6TL4ERNGJP5HUTX5CJI5ANCNFSM6AAAAAA5N2DDBY>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
