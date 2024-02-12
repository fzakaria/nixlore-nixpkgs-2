From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: executing 'git': No such file or directory` when executing `nixos-rebuild switch` with `doas`
Date: Mon, 12 Feb 2024 20:36:41 +0000
Message-ID: <251254.c1939531737@nixpkgs.nixlore.dev>
In-Reply-To: <251254@nixpkgs.nixlore.dev>
References: <251254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251254#issuecomment-1939531737
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work if you move `git` to your system config rather than your user's config?

I had the same issue and this fixed it for me too. Thanks.

> Although I would prefer to keep using the `home-manager` git version, as it has a module which abstracts out some of the configuration.

You can still use the home-manager module and it's abstraction.
