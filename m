From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Mon, 11 Aug 2025 14:34:24 +0000
Message-ID: <208951.c3175145357@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3175145357
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for not being able to use `git` anymore on aarch64-darwin (M3).

> AFAIU, this is some fun nondeterminism somewhere (cc [@reckenrode](https://github.com/reckenrode)).
> 
> `--check` producing invalid code signatures is expected, but if you do something along the lines of `nix-store --delete /nix/store/xxx-git` and then rebuild it with substituters disabled, you should get a working Git binary without having to make some random change to the derivation.

I can't run that `--delete`, because the path is still 'live'. I'll switch back to my previous home-manager generation/configuration probably.

This might qualify for some kind of urgent fix/escalation if we have something like that (I know it's mostly volunteers etc.)?
