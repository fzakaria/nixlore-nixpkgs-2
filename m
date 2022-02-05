From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sat, 05 Feb 2022 20:11:44 +0000
Message-ID: <158098.r873966540@nixpkgs.nixlore.dev>
In-Reply-To: <158098@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#pullrequestreview-873966540
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general I approve with the changes, but the commit history is a bit of a mess.

`php.extensions.composer: 2.2.3 -> 2.2.5` should be `php.packages.composer: 2.2.3 -> 2.2.5`

Same for:
 - php-cs-fixer
 - php-parallel-lint
 - phpcs
 - phpmd
 - phpstan
 - psalm
 - psysh

`amqp` and `redis` however belongs in `php.extensions`.

The rest looks fine, including the commit that refactors a bunch of extensions source attributes 🙂
