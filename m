From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetch-kde-qt.sh: support current layout of download.kde.org
Date: Wed, 02 Dec 2020 12:17:28 +0000
Message-ID: <104684.c737194414@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684#issuecomment-737194414
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you do not supply $1 you get the following:
> 
> ```
> ./maintainers/scripts/fetch-kde-qt.sh
> these paths will be fetched (0.63 MiB download, 3.09 MiB unpacked):
>   /nix/store/xax35k4di9hxm0xsim0lbfdsami32dip-wget-1.20.3
> copying path '/nix/store/xax35k4di9hxm0xsim0lbfdsami32dip-wget-1.20.3' from 'https://cache.nixos.org'...
> ./maintainers/scripts/fetch-kde-qt.sh: line 7: $1: unbound variable
> ```
> 
> Can you default this to `--help` and add an usage example there?
> 
> Something like eg `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/kde-frameworks/` is totally fine.

Done.
