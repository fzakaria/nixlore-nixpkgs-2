From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Mon, 23 Jan 2023 20:14:14 +0000
Message-ID: <212296.c1400919895@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1400919895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and this is my mistake there. I was misled and I was thinking about `php-parallel-lint`, but apparently it works in it because there is no dependency (https://github.com/php-parallel-lint/PHP-Parallel-Lint/blob/develop/composer.json). I checked and this is the only one like that.

Sorry for the confusion, but there is currently no easy and clean solution to build a phar on NixOS, I hope to dedicate a bit of time on this this year.
