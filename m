From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Mon, 10 Jul 2023 00:04:34 +0000
Message-ID: <169733.c1627869356@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1627869356
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i had a similar issue (flock error). Turns out in `/var/lib/nextcloud/config` there was a file called `override.config.php` which pointed to an nonexisting file. removing the override.config.php resulted in nextcloud starting up again.
