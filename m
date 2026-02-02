From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Mon, 02 Feb 2026 11:01:15 +0000
Message-ID: <225601.c3834435540@nixpkgs.nixlore.dev>
In-Reply-To: <225601@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#issuecomment-3834435540
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > mkSecrets is also quite useful for hiding something like the port since it can be used to narrow down which router might be yours
> 
> It sounds like a better strategy would be to just stick to defaults, at least in this example, i2pd already randomly chooses port by default.
> 
> > i still havent managed to get the permissions to work, i always get permssion denied on /var/liv/i2pd
> 
> What are you trying to do? Systemd should manage this stuff itself. And btw, it actually symlinks /var/lib/i2pd -> private/i2pd, which is owned by root and 700'ed, so it wouldn't be exposed in case of uid reuse.

it turns out it was an issue with impermanence, sorry for the false alarm :see_no_evil:
