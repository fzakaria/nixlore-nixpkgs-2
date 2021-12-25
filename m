From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sat, 25 Dec 2021 15:22:47 +0000
Message-ID: <150285.c1001035551@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-1001035551
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After a bit of testing, I noticed that we cannot use Microsoft accounts if we recompile from sources, see [MultiMC/Launcher#4087](https://github.com/MultiMC/Launcher/issues/4087).
> 
> Maybe the best option would be:
> 
>     1. Update/rename multimc to devlauncher, a version recompiled from sources that cannot use Microsoft login.
> 
>     2. Add another non-free package named `multimc-bin` which uses the upstream binary https://files.multimc.org/downloads/mmc-stable-lin64.tar.gz.

It is possible to log in to Microsoft accounts, [this has been documented on the Wiki](https://nixos.wiki/wiki/MultiMC). For that reason, there is no need for `multimc-bin`, see [this comment](https://github.com/NixOS/nixpkgs/issues/143022#issuecomment-952094281).

Also I can confirm that this PR works with Microsoft Accounts. (At least it did last week)
