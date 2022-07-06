From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Wed, 06 Jul 2022 01:33:42 +0000
Message-ID: <179772.c1175677991@nixpkgs.nixlore.dev>
In-Reply-To: <179772@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#issuecomment-1175677991
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > host1 = nixpkgs.lib.nixosSystem {
> > system = ...;
> 
> Plug: `system` [shouldn't](https://github.com/NixOS/nixpkgs/pull/177012) be necessary when specified in a module or in `hardware-configuration.nix` ([merged](https://github.com/NixOS/nixpkgs/pull/177672)).

I am using `nixos-22.05`, perhaps I should switch to `unstable`...
