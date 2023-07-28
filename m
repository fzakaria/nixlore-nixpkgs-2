From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Fri, 28 Jul 2023 09:46:00 +0000
Message-ID: <244775.c1655396351@nixpkgs.nixlore.dev>
In-Reply-To: <244775@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#issuecomment-1655396351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, `with` is not a syntatic sugar. It was abused as syntatic sugar, but it isn't. So, it is far from being amenable to automation.
> 
> Indeed, I have given a NixOS-blessed reference about this issue:
> 
> [nix.dev/recipes/best-practices#with-scopes](https://nix.dev/recipes/best-practices#with-scopes)
> 
> For completion, here is a more technical post about the hurdles of `with`:
> 
> [tweag.io/blog/2023-01-24-nix-with-with-nickel](https://www.tweag.io/blog/2023-01-24-nix-with-with-nickel/)
> 
> The examples are instructive.

Yes but the using ``with lib;`` in a limited scope like meta is definitely not a problem. Using something like ``with pkgs; with qtPackages; with plasma5Packages;`` over a 500 line file is definitely a problem and has to be improved.
