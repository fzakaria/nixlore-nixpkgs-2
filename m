From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:20:16 +0000
Message-ID: <208712.c1374942333@nixpkgs.nixlore.dev>
In-Reply-To: <208712@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#issuecomment-1374942333
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

> My Cloudlog instance is unfortunately not running on NixOS

Hopefully we can rectify that :)

> Secrets are passed through the store.

Yes, that happens when using the `password` option. There is also `passwordFile` which can be used with secret managers like sops-nix, agenix, or krops.

> When writing database.php the various options are not properly escaped.

Good catch, will deal with that. Probably the case with `config.php` as well.
