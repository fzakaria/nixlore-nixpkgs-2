From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: use mountpoint as store
Date: Sat, 03 Oct 2020 19:01:54 +0000
Message-ID: <99493.c703150389@nixpkgs.nixlore.dev>
In-Reply-To: <99493@nixpkgs.nixlore.dev>
References: <99493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99493#issuecomment-703150389
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please forgive my incompetence, but what's the simplest way to test this from the live CD?
> 
> EDIT: I figured it out, built a new ISO.
> 
> I now get the following error:
> 
> ```
> [nixos@nixos:~]$ sudo nixos-install --flake github:ncfavier/config#wo
> building the flake in github:ncfavier/config/3c42d9e9f22d86a8f0c3595751c892e5a5bcbf47...
> error: --- InvalidPath ----------------------------------------------------- nix
> path '/nix/store/nvmqjsr9nh3vy7w2p6bqqmrjs17q5dfc-nix-3.0pre20200829_f156513' is not valid
> ```
> 
> I believe this is linked to [NixOS/nix#4081](https://github.com/NixOS/nix/issues/4081).

as a workaround you can try with `--impure`
