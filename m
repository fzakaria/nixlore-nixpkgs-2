From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] phpPackages and phpExtensions updates
Date: Sat, 24 Oct 2020 12:25:31 +0000
Message-ID: <101535.c715907609@nixpkgs.nixlore.dev>
In-Reply-To: <101535@nixpkgs.nixlore.dev>
References: <101535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101535#issuecomment-715907609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101535` [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- adminer
- php73Extensions.couchbase
- php73Extensions.igbinary
- php73Extensions.mailparse
- php73Extensions.mongodb
- php73Extensions.protobuf
- php73Extensions.redis
- php73Extensions.xdebug
- php73Extensions.yaml
- phpExtensions.ast (php74Extensions.ast)
- phpExtensions.couchbase (php74Extensions.couchbase)
- phpExtensions.event (php74Extensions.event)
- phpExtensions.igbinary (php74Extensions.igbinary)
- phpExtensions.mailparse (php74Extensions.mailparse)
- phpExtensions.protobuf (php74Extensions.protobuf)
- phpExtensions.redis (php74Extensions.redis)
- phpExtensions.xdebug (php74Extensions.xdebug)
- phpExtensions.yaml (php74Extensions.yaml)

  15 packages built:

- php73Extensions.ast
- php73Extensions.event
- php73Packages.composer
- php73Packages.php-parallel-lint
- php73Packages.phpcbf
- php73Packages.phpcs
- php73Packages.phpstan
- php73Packages.psysh
- phpExtensions.mongodb (php74Extensions.mongodb)
- phpPackages.composer (php74Packages.composer)
- phpPackages.php-parallel-lint (php74Packages.php-parallel-lint)
- phpPackages.phpcbf (php74Packages.phpcbf)
- phpPackages.phpcs (php74Packages.phpcs)
- phpPackages.phpstan (php74Packages.phpstan)
- phpPackages.psysh (php74Packages.psysh)

Edit: Not sure why those build fails.. If I built them alone everything works...
