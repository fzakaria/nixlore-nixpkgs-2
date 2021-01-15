From: "dxops" <dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP_INI_SCAN_DIR env variable ignored by php binary
Date: Fri, 15 Jan 2021 11:53:51 +0000
Message-ID: <109383.c760898587@nixpkgs.nixlore.dev>
In-Reply-To: <109383@nixpkgs.nixlore.dev>
References: <109383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109383#issuecomment-760898587
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse sure, I'm working on this kind of setup for my long running projects and I love it. Just migrated from 20.03 where we haven't soo much options.

However, for some short term scenarions (like clone, patch, test, remove) creating nix config is not an option. Most of projects maintain their own php.ini and symfony tool use them both for cli and web/fpm without any additional setup and cost.

I'm ok to use php -d / php -c php.ini, but https://symfony.com/doc/current/setup/symfony_server.html#enabling-php-fpm still ignores custom ini files on 20.09
