From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: use php.ini for cron job as well
Date: Wed, 03 Jun 2020 10:22:12 +0000
Message-ID: <89392.c638104141@nixpkgs.nixlore.dev>
In-Reply-To: <89392@nixpkgs.nixlore.dev>
References: <89392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89392#issuecomment-638104141
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets complicated because the new `phpIni` option could be misleading. `phpfpm` pools will also read from `php.buildEnv { extraConfig }` if provided.

Let's pull in a few more minds to make sure we get this done in the most understandable way possible by pulling in a few more minds to mull this over... @NixOS/php and @jtojnar.
