From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 12 Jun 2023 22:22:06 +0000
Message-ID: <225401.c1588189120@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#issuecomment-1588189120
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this Composer plugin based, would this mean that nixpkgs would gain support to package [Symfony Flex](https://github.com/symfony/flex/) based projects? Of notability right now is [Kbin](https://codeberg.org/Kbin/kbin-core), which uses Composer together with the Flex Composer plugin, which uses its own `symfony.lock` file in addition to `composer.lock`. Or is this out-of-scope for this PR?
