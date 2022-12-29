From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Thu, 29 Dec 2022 17:21:41 +0000
Message-ID: <207605.r1232657457@nixpkgs.nixlore.dev>
In-Reply-To: <207605@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#pullrequestreview-1232657457
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks for the work!

nixpkgs-review is happy on x86_64, I did some functional tests with XDebug, PCOV, APCu, PHPCS and Psalm and it looks good.

Tests of the `gnupg` extension are flaky but this is not something new.

I'm waiting ofborg before merging.

Result of `nixpkgs-review pr 207605` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- php80Extensions.gnupg

  62 packages built:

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
- php81Extensions.gnupg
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
- php82Extensions.gnupg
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
