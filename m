From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.9.0 -> 0.10.0
Date: Thu, 22 Jul 2021 07:44:59 +0000
Message-ID: <130631.c884717551@nixpkgs.nixlore.dev>
In-Reply-To: <130631@nixpkgs.nixlore.dev>
References: <130631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130631#issuecomment-884717551
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be backported to 21.05 given at least one critical bug ([flameshot-org/flameshot#1730](https://github.com/flameshot-org/flameshot/issues/1730)) present in 0.9.0 (the current version in nixos-21.05) that is fixed in 0.10.0 (the current nixpkgs-unstable version)?
> 
> If yes, is it possible to use the "backport release-21.05" label or should I [manually file such a PR](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes)?

Does the bug exist in [0.6.0](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/tools/misc/flameshot/default.nix#L10)?
