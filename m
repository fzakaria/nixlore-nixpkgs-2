From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix glibc issue on darwin
Date: Thu, 24 Aug 2023 09:14:53 +0000
Message-ID: <250931.c1691314786@nixpkgs.nixlore.dev>
In-Reply-To: <250931@nixpkgs.nixlore.dev>
References: <250931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250931#issuecomment-1691314786
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >     error: Package ‘glibc-nolibgcc-2.37-8’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/development/libraries/glibc/default.nix:174 is not available on the requested hostPlatform:
> 
> @bobrik so why does the CI skip the run instead of failing?
> 
> 

This should not be a hard error, because it isn't an error on the Nix level, but rather on the Operating System level.
