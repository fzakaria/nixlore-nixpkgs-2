From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:15:21 +0000
Message-ID: <207605.r1231925576@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#pullrequestreview-1231925576
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

OpenSwoole ([4.12.0 -> 22.0.0](https://openswoole.com/article/v22-0-0-released#changelog)) has some breaking changes but all the other package bumps are minor.
The upgrade to Psalm 5 ([4.29.0 -> 5.4.0](https://psalm.dev/articles/psalm-5)) is not really an issue, the only really breaking change
is the drop of the legacy plugin API but plugins does not work when the .phar archive is used.

I made a few comments regarding on how the version string is formatted to be consistent with the rest of nixpkgs.

Result of `nixpkgs-review pr 207605` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- php80Extensions.gnupg

  2 packages failed to build:

- php81Extensions.gnupg
- php82Extensions.gnupg

  60 packages built:

- php80Extensions.amqp
- php80Extensions.apcu
- php80Extensions.ast
- php80Extensions.ds
- php80Extensions.openswoole
- php80Extensions.pcov
- php80Extensions.redis
- php80Extensions.swoole
- php80Extensions.xdebug
- php80Packages.box
- php80Packages.grumphp
- php80Packages.phive
- php80Packages.php-cs-fixer
- php80Packages.php-parallel-lint
- php80Packages.phpcbf
- php80Packages.phpcs
- php80Packages.phpmd
- php80Packages.phpstan
- php80Packages.psalm
- php80Packages.psysh
- php81Extensions.amqp
- php81Extensions.apcu
- php81Extensions.ast
- php81Extensions.ds
- php81Extensions.openswoole
- php81Extensions.pcov
- php81Extensions.redis
- php81Extensions.swoole
- php81Extensions.xdebug
- php81Packages.box
- php81Packages.grumphp
- php81Packages.phive
- php81Packages.php-cs-fixer
- php81Packages.php-parallel-lint
- php81Packages.phpcbf
- php81Packages.phpcs
- php81Packages.phpmd
- php81Packages.phpstan
- php81Packages.psalm
- php81Packages.psysh
- php82Extensions.amqp
- php82Extensions.apcu
- php82Extensions.ast
- php82Extensions.ds
- php82Extensions.openswoole
- php82Extensions.pcov
- php82Extensions.redis
- php82Extensions.swoole
- php82Extensions.xdebug
- php82Packages.box
- php82Packages.grumphp
- php82Packages.phive
- php82Packages.php-cs-fixer
- php82Packages.php-parallel-lint
- php82Packages.phpcbf
- php82Packages.phpcs
- php82Packages.phpmd
- php82Packages.phpstan
- php82Packages.psalm
- php82Packages.psysh
